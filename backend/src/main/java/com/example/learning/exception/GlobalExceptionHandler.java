package com.example.learning.exception;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.util.HashMap;
import java.util.Map;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(RuntimeException.class)
    public ResponseEntity<Map<String, Object>> handleRuntimeException(RuntimeException e) {
        Map<String, Object> response = new HashMap<>();
        response.put("success", false);
        response.put("message", e.getMessage());
        
        // 根据错误消息判断HTTP状态码
        String message = e.getMessage();
        HttpStatus status = HttpStatus.INTERNAL_SERVER_ERROR;
        
        if (message != null) {
            if (message.contains("已经报名") || message.contains("已存在") || message.contains("重复")) {
                status = HttpStatus.CONFLICT; // 409
            } else if (message.contains("不存在") || message.contains("未找到")) {
                status = HttpStatus.NOT_FOUND; // 404
            } else if (message.contains("权限") || message.contains("禁止")) {
                status = HttpStatus.FORBIDDEN; // 403
            } else if (message.contains("用户名") || message.contains("密码") || message.contains("登录")) {
                status = HttpStatus.UNAUTHORIZED; // 401
            } else if (message.contains("参数") || message.contains("格式") || message.contains("无效")) {
                status = HttpStatus.BAD_REQUEST; // 400
            }
        }
        
        return ResponseEntity.status(status).body(response);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<Map<String, Object>> handleException(Exception e) {
        Map<String, Object> response = new HashMap<>();
        response.put("success", false);
        response.put("message", "服务器内部错误: " + e.getMessage());
        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
    }
}

