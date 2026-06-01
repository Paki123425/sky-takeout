package com.sky.mapper;

import com.sky.entity.AiChatMessage;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface AiChatMessageMapper {

    void insert(AiChatMessage message);

    List<AiChatMessage> selectByUserId(Long userId, Integer limit);

    List<AiChatMessage> selectByEmployeeId(Long employeeId, Integer limit);
}
