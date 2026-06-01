package com.sky.entity;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * AI聊天消息
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AiChatMessage implements Serializable {

    private static final long serialVersionUID = 1L;

    private Long id;

    private Long userId;

    private Long employeeId;

    private String role;

    private String content;

    private LocalDateTime createTime;
}
