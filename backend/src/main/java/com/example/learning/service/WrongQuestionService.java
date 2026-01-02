package com.example.learning.service;

import com.example.learning.entity.WrongQuestion;
import com.example.learning.entity.User;
import com.example.learning.repository.WrongQuestionRepository;
import com.example.learning.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class WrongQuestionService {
    private final WrongQuestionRepository wrongQuestionRepository;
    private final UserRepository userRepository;

    public List<WrongQuestion> getWrongQuestionsByStudent(Long studentId) {
        User student = userRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("学生不存在"));
        return wrongQuestionRepository.findByStudent(student);
    }

    @Transactional
    public WrongQuestion addWrongQuestion(WrongQuestion wrongQuestion, Long studentId) {
        User student = userRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("学生不存在"));
        wrongQuestion.setStudent(student);
        return wrongQuestionRepository.save(wrongQuestion);
    }

    @Transactional
    public void deleteWrongQuestion(Long id) {
        wrongQuestionRepository.deleteById(id);
    }
}

