package com.example.learning.controller;

import com.example.learning.service.ReportService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/reports")
@RequiredArgsConstructor
@CrossOrigin
public class ReportController {
    private final ReportService reportService;

    @GetMapping("/student/{studentId}/progress")
    public ResponseEntity<Map<String, Object>> getStudentProgressReport(@PathVariable Long studentId) {
        return ResponseEntity.ok(reportService.getStudentProgressReport(studentId));
    }

    @GetMapping("/course/{courseId}/learning")
    public ResponseEntity<Map<String, Object>> getCourseLearningReport(@PathVariable Long courseId) {
        return ResponseEntity.ok(reportService.getCourseLearningReport(courseId));
    }
}

