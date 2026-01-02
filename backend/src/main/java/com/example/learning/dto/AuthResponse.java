package com.example.learning.dto;

import lombok.Data;
import com.example.learning.entity.User.Role;

@Data
public class AuthResponse {
    private String token;
    private Long userId;
    private String username;
    private Role role;
    private String realName;
}

