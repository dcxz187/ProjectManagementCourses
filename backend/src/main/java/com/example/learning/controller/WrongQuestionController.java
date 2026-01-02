package com.example.learning.controller;

import com.example.learning.entity.WrongQuestion;
import com.example.learning.service.WrongQuestionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/wrong-questions")
@RequiredArgsConstructor
@CrossOrigin
public class WrongQuestionController {
    private final WrongQuestionService wrongQuestionService;

    @GetMapping("/student/{studentId}")
    public ResponseEntity<List<WrongQuestion>> getWrongQuestionsByStudent(@PathVariable Long studentId) {
        return ResponseEntity.ok(wrongQuestionService.getWrongQuestionsByStudent(studentId));
    }

    @PostMapping
    public ResponseEntity<WrongQuestion> addWrongQuestion(
            @RequestBody WrongQuestion wrongQuestion,
            @RequestParam Long studentId) {
        return ResponseEntity.ok(wrongQuestionService.addWrongQuestion(wrongQuestion, studentId));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteWrongQuestion(@PathVariable Long id) {
        wrongQuestionService.deleteWrongQuestion(id);
        return ResponseEntity.ok().build();
    }
}

