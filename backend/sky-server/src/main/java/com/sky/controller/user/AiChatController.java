package com.sky.controller.user;

import com.sky.context.BaseContext;
import com.sky.dto.AiChatDTO;
import com.sky.result.Result;
import com.sky.service.AiChatService;
import com.sky.vo.AiChatVO;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.util.List;

@RestController("userAiChatController")
@RequestMapping("/user/chat")
@Api(tags = "C端-智能聊天助手")
@Slf4j
public class AiChatController {

    @Autowired
    private AiChatService aiChatService;

    @GetMapping(value = "/stream", produces = "text/event-stream;charset=UTF-8")
    @ApiOperation("发送消息（流式）")
    public SseEmitter chatStream(AiChatDTO dto) {
        Long userId = BaseContext.getCurrentId();
        log.info("C端用户{}发起AI对话: {}", userId, dto.getMessage());
        return aiChatService.chatStream(dto, userId, "user");
    }

    @GetMapping("/history")
    @ApiOperation("查询历史消息")
    public Result<List<AiChatVO>> history() {
        Long userId = BaseContext.getCurrentId();
        List<AiChatVO> history = aiChatService.history(userId, "user");
        return Result.success(history);
    }
}
