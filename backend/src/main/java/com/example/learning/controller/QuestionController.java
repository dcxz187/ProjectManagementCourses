package com.example.learning.controller;

import com.example.learning.entity.Question;
import com.example.learning.service.QuestionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/questions")
@RequiredArgsConstructor
@CrossOrigin
public class QuestionController {
    private final QuestionService questionService;

    @GetMapping("/course/{courseId}")
    public ResponseEntity<List<Question>> getQuestionsByCourse(@PathVariable Long courseId) {
        return ResponseEntity.ok(questionService.getQuestionsByCourse(courseId));
    }

    @GetMapping("/course/{courseId}/pending")
    public ResponseEntity<List<Question>> getPendingQuestions(@PathVariable Long courseId) {
        return ResponseEntity.ok(questionService.getPendingQuestions(courseId));
    }

    @PostMapping("/ask")
    public ResponseEntity<Question> askQuestion(@RequestBody Map<String, Object> request) {
        Long courseId = Long.valueOf(request.get("courseId").toString());
        Long studentId = Long.valueOf(request.get("studentId").toString());
        String title = (String) request.get("title");
        String content = (String) request.get("content");
        return ResponseEntity.ok(questionService.askQuestion(courseId, studentId, title, content));
    }

    @PutMapping("/{questionId}/answer")
    public ResponseEntity<Question> answerQuestion(
            @PathVariable Long questionId,
            @RequestBody Map<String, Object> request) {
        Long teacherId = Long.valueOf(request.get("teacherId").toString());
        String answer = (String) request.get("answer");
        return ResponseEntity.ok(questionService.answerQuestion(questionId, teacherId, answer));
    }

    @GetMapping("/student/{studentId}")
    public ResponseEntity<List<Question>> getQuestionsByStudent(@PathVariable Long studentId) {
        return ResponseEntity.ok(questionService.getQuestionsByStudent(studentId));
    }

    @GetMapping("/teacher/{teacherId}")
    public ResponseEntity<List<Question>> getQuestionsByTeacher(@PathVariable Long teacherId) {
        return ResponseEntity.ok(questionService.getQuestionsByTeacher(teacherId));
    }
}

