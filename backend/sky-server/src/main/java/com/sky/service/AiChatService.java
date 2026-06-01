package com.sky.service;

import com.sky.dto.AiChatDTO;
import com.sky.vo.AiChatVO;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.util.List;

public interface AiChatService {

    SseEmitter chatStream(AiChatDTO dto, Long userId, String userType);

    List<AiChatVO> history(Long userId, String userType);
}
