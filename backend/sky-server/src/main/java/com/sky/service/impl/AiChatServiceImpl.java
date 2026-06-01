package com.sky.service.impl;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.sky.config.AiConfig;
import com.sky.constant.AiConstant;
import com.sky.constant.StatusConstant;
import com.sky.dto.AiChatDTO;
import com.sky.entity.AiChatMessage;
import com.sky.entity.Dish;
import com.sky.entity.Setmeal;
import com.sky.mapper.AiChatMessageMapper;
import com.sky.mapper.DishMapper;
import com.sky.mapper.SetmealMapper;
import com.sky.service.AiChatService;
import com.sky.vo.AiChatVO;
import lombok.extern.slf4j.Slf4j;
import okhttp3.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

@Service
@Slf4j
public class AiChatServiceImpl implements AiChatService {

    @Autowired
    private AiConfig aiConfig;

    @Autowired
    private AiChatMessageMapper aiChatMessageMapper;

    @Autowired
    private DishMapper dishMapper;

    @Autowired
    private SetmealMapper setmealMapper;

    private final OkHttpClient httpClient = new OkHttpClient.Builder()
            .connectTimeout(30, java.util.concurrent.TimeUnit.SECONDS)
            .readTimeout(120, java.util.concurrent.TimeUnit.SECONDS)
            .build();

    @Override
    public SseEmitter chatStream(AiChatDTO dto, Long userId, String userType) {
        SseEmitter emitter = new SseEmitter(AiConstant.SSE_TIMEOUT);

        new Thread(() -> {
            StringBuilder fullResponse = new StringBuilder();
            try {
                String userMessage = dto.getMessage();
                if (userMessage == null || userMessage.trim().isEmpty()) {
                    emitter.send(SseEmitter.event().data("[ERROR] 消息不能为空"));
                    emitter.complete();
                    return;
                }

                List<AiChatMessage> history = getHistory(userId, userType);
                String systemPrompt = buildSystemPrompt();

                JSONArray messages = buildMessages(systemPrompt, history, userMessage);

                String requestBody = buildRequestBody(messages);

                String apiUrl = aiConfig.getBaseUrl() + "/v1/chat/completions";
                Request request = new Request.Builder()
                        .url(apiUrl)
                        .header("Authorization", "Bearer " + aiConfig.getApiKey())
                        .header("Content-Type", "application/json")
                        .header("Accept", "text/event-stream")
                        .post(RequestBody.create(requestBody, MediaType.parse("application/json; charset=utf-8")))
                        .build();

                try (Response response = httpClient.newCall(request).execute()) {
                    if (!response.isSuccessful()) {
                        String errorBody = response.body() != null ? response.body().string() : "Unknown error";
                        log.error("AI API error: {} - {}", response.code(), errorBody);
                        emitter.send(SseEmitter.event().data("[ERROR] AI 助手暂时不可用，请稍后再试"));
                        emitter.complete();
                        return;
                    }

                    BufferedReader reader = new BufferedReader(
                            new InputStreamReader(response.body().byteStream(), java.nio.charset.StandardCharsets.UTF_8));
                    String line;
                    while ((line = reader.readLine()) != null) {
                        if (line.startsWith("data:")) {
                            String data = line.substring(5).strip();
                            if ("[DONE]".equals(data)) {
                                break;
                            }
                            if (data.isEmpty()) continue;
                            try {
                                JSONObject json = JSON.parseObject(data);
                                JSONArray choices = json.getJSONArray("choices");
                                if (choices != null && !choices.isEmpty()) {
                                    JSONObject first = choices.getJSONObject(0);
                                    JSONObject delta = first.getJSONObject("delta");
                                    if (delta == null) {
                                        delta = first.getJSONObject("message");
                                    }
                                    if (delta != null) {
                                        String content = delta.getString("content");
                                        if (content != null) {
                                            fullResponse.append(content);
                                            emitter.send(SseEmitter.event().data(content));
                                        }
                                    }
                                }
                            } catch (Exception e) {
                                log.warn("Failed to parse SSE data: {}", data);
                            }
                        }
                    }

                    saveMessage(userId, userType, AiConstant.ROLE_USER, userMessage);
                    saveMessage(userId, userType, AiConstant.ROLE_ASSISTANT, fullResponse.toString());

                    emitter.complete();
                }
            } catch (Exception e) {
                log.error("AI chat stream error", e);
                try {
                    emitter.send(SseEmitter.event().data("[ERROR] AI 助手暂时不可用，请稍后再试", org.springframework.http.MediaType.TEXT_PLAIN));
                    emitter.complete();
                } catch (IOException ex) {
                    emitter.completeWithError(ex);
                }
            }
        }).start();

        return emitter;
    }

    @Override
    public List<AiChatVO> history(Long userId, String userType) {
        List<AiChatMessage> messages = getHistory(userId, userType);
        return messages.stream()
                .map(m -> AiChatVO.builder()
                        .id(m.getId())
                        .role(m.getRole())
                        .content(m.getContent())
                        .createTime(m.getCreateTime())
                        .build())
                .collect(Collectors.toList());
    }

    private List<AiChatMessage> getHistory(Long userId, String userType) {
        if (AiConstant.USER_TYPE_CUSTOMER.equals(userType)) {
            return aiChatMessageMapper.selectByUserId(userId, AiConstant.HISTORY_LIMIT);
        } else {
            return aiChatMessageMapper.selectByEmployeeId(userId, AiConstant.HISTORY_LIMIT);
        }
    }

    private void saveMessage(Long userId, String userType, String role, String content) {
        AiChatMessage message = AiChatMessage.builder()
                .role(role)
                .content(content)
                .createTime(LocalDateTime.now())
                .build();
        if (AiConstant.USER_TYPE_CUSTOMER.equals(userType)) {
            message.setUserId(userId);
        } else {
            message.setEmployeeId(userId);
        }
        aiChatMessageMapper.insert(message);
    }

    private String buildSystemPrompt() {
        StringBuilder prompt = new StringBuilder(aiConfig.getSystemPrompt());

        try {
            Dish dishQuery = Dish.builder().status(StatusConstant.ENABLE).build();
            List<Dish> dishes = dishMapper.list(dishQuery);
            if (!dishes.isEmpty()) {
                prompt.append("\n\n## 今日可售菜品\n");
                for (Dish dish : dishes) {
                    prompt.append(String.format("- %s（¥%.2f）: %s%n",
                            dish.getName(), dish.getPrice(),
                            dish.getDescription() != null ? dish.getDescription() : "暂无描述"));
                }
            }

            Setmeal setmealQuery = Setmeal.builder().status(StatusConstant.ENABLE).build();
            List<Setmeal> setmeals = setmealMapper.list(setmealQuery);
            if (!setmeals.isEmpty()) {
                prompt.append("\n## 今日可售套餐\n");
                for (Setmeal sm : setmeals) {
                    prompt.append(String.format("- %s（¥%.2f）: %s%n",
                            sm.getName(), sm.getPrice(),
                            sm.getDescription() != null ? sm.getDescription() : "暂无描述"));
                }
            }
        } catch (Exception e) {
            log.warn("Failed to load menu data for AI prompt", e);
        }

        return prompt.toString();
    }

    private JSONArray buildMessages(String systemPrompt, List<AiChatMessage> history, String userMessage) {
        JSONArray messages = new JSONArray();

        JSONObject systemMsg = new JSONObject();
        systemMsg.put("role", "system");
        systemMsg.put("content", systemPrompt);
        messages.add(systemMsg);

        List<AiChatMessage> reversed = new ArrayList<>(history);
        Collections.reverse(reversed);
        for (AiChatMessage msg : reversed) {
            JSONObject histMsg = new JSONObject();
            histMsg.put("role", msg.getRole());
            histMsg.put("content", msg.getContent());
            messages.add(histMsg);
        }

        JSONObject userMsg = new JSONObject();
        userMsg.put("role", "user");
        userMsg.put("content", userMessage);
        messages.add(userMsg);

        return messages;
    }

    private String buildRequestBody(JSONArray messages) {
        JSONObject body = new JSONObject();
        body.put("model", aiConfig.getModel());
        body.put("messages", messages);
        body.put("stream", true);
        body.put("max_tokens", aiConfig.getMaxTokens());
        body.put("temperature", aiConfig.getTemperature());
        return body.toJSONString();
    }
}
