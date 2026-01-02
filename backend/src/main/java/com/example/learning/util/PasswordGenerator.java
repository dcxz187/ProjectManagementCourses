package com.example.learning.util;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

/**
 * 密码哈希生成工具
 * 用于生成测试数据的BCrypt密码哈希
 * 运行main方法可以生成密码123456的哈希值
 */
public class PasswordGenerator {
    public static void main(String[] args) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        String password = "123456";
        String hashedPassword = encoder.encode(password);
        System.out.println("原始密码: " + password);
        System.out.println("BCrypt哈希: " + hashedPassword);
        System.out.println("\nSQL插入语句示例:");
        System.out.println("INSERT INTO users (username, password, role) VALUES ('test', '" + hashedPassword + "', 'STUDENT');");
        
        // 验证
        boolean matches = encoder.matches(password, hashedPassword);
        System.out.println("\n验证结果: " + (matches ? "成功" : "失败"));
    }
}

