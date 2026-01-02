package com.example.learning.dto;

import lombok.Data;
import com.example.learning.entity.User.Role;

@Data
public class RegisterRequest {
    private String username;
    private String password;
    private String realName;
    private String email;
    private String phone;
    private Role role;
}

