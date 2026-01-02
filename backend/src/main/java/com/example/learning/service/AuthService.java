package com.example.learning.service;

import com.example.learning.dto.AuthResponse;
import com.example.learning.dto.LoginRequest;
import com.example.learning.dto.RegisterRequest;
import com.example.learning.entity.User;
import com.example.learning.repository.UserRepository;
import com.example.learning.util.JwtUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AuthService {
    private final UserRepository userRepository;
    private final JwtUtil jwtUtil;

    public AuthResponse register(RegisterRequest request) {
        // 验证输入
        if (request.getUsername() == null || request.getUsername().trim().isEmpty()) {
            throw new RuntimeException("用户名不能为空");
        }
        if (request.getPassword() == null || request.getPassword().trim().isEmpty()) {
            throw new RuntimeException("密码不能为空");
        }

        String username = request.getUsername().trim();
        if (userRepository.existsByUsername(username)) {
            throw new RuntimeException("用户名已存在");
        }

        User user = new User();
        user.setUsername(username);
        // 直接存储明文密码，不进行加密（去除前后空格）
        user.setPassword(request.getPassword().trim());
        user.setRealName(request.getRealName() != null ? request.getRealName().trim() : null);
        user.setEmail(request.getEmail() != null ? request.getEmail().trim() : null);
        user.setPhone(request.getPhone() != null ? request.getPhone().trim() : null);
        user.setRole(request.getRole() != null ? request.getRole() : User.Role.STUDENT);

        user = userRepository.save(user);

        String token = jwtUtil.generateToken(user.getUsername());

        AuthResponse response = new AuthResponse();
        response.setToken(token);
        response.setUserId(user.getId());
        response.setUsername(user.getUsername());
        response.setRole(user.getRole());
        response.setRealName(user.getRealName());
        return response;
    }

    public AuthResponse login(LoginRequest request) {
        // 检查用户名和密码是否为空
        if (request.getUsername() == null || request.getUsername().trim().isEmpty()) {
            throw new RuntimeException("用户名不能为空");
        }
        if (request.getPassword() == null || request.getPassword().trim().isEmpty()) {
            throw new RuntimeException("密码不能为空");
        }

        // 查找用户
        User user = userRepository.findByUsername(request.getUsername().trim())
                .orElseThrow(() -> new RuntimeException("用户名不存在"));

        // 检查用户密码是否为空
        if (user.getPassword() == null) {
            throw new RuntimeException("用户密码未设置");
        }

        // 直接比较明文密码（去除前后空格）
        if (!request.getPassword().trim().equals(user.getPassword().trim())) {
            throw new RuntimeException("密码错误");
        }

        String token = jwtUtil.generateToken(user.getUsername());

        AuthResponse response = new AuthResponse();
        response.setToken(token);
        response.setUserId(user.getId());
        response.setUsername(user.getUsername());
        response.setRole(user.getRole());
        response.setRealName(user.getRealName());
        return response;
    }
}

