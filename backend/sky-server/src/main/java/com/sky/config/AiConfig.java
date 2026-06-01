package com.sky.config;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import javax.annotation.PostConstruct;

@Data
@Component
@ConfigurationProperties(prefix = "sky.ai")
@Slf4j
public class AiConfig {

    private String apiKey;
    private String baseUrl;
    private String model;
    private Integer maxTokens;
    private Double temperature;
    private String systemPrompt;

    @PostConstruct
    public void validate() {
        if ("unset".equals(apiKey) || apiKey == null || apiKey.isBlank()) {
            log.error("========================================");
            log.error("  AI API Key 未配置！");
            log.error("  请设置环境变量: SKY_AI_API_KEY=your-key");
            log.error("  获取地址: https://bailian.console.aliyun.com/");
            log.error("  或 JVM 参数: -Dsky.ai.api-key=your-key");
            log.error("========================================");
            throw new IllegalStateException(
                "sky.ai.api-key is not set. " +
                "Set environment variable SKY_AI_API_KEY or JVM argument -Dsky.ai.api-key"
            );
        }
        log.info("AI config loaded: model={}, base-url={}", model, baseUrl);
    }
}
