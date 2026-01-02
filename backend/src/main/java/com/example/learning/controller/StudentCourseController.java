package com.example.learning.controller;

import com.example.learning.entity.StudentCourse;
import com.example.learning.service.StudentCourseService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/student-courses")
@RequiredArgsConstructor
@CrossOrigin
public class StudentCourseController {
    private final StudentCourseService studentCourseService;

    @PostMapping("/enroll")
    public ResponseEntity<StudentCourse> enrollCourse(@RequestBody Map<String, Long> request) {
        Long studentId = request.get("studentId");
        Long courseId = request.get("courseId");
        return ResponseEntity.ok(studentCourseService.enrollCourse(studentId, courseId));
    }

    @GetMapping("/student/{studentId}")
    public ResponseEntity<List<StudentCourse>> getStudentCourses(@PathVariable Long studentId) {
        return ResponseEntity.ok(studentCourseService.getStudentCourses(studentId));
    }

    @PutMapping("/{id}/progress")
    public ResponseEntity<Void> updateProgress(@PathVariable Long id, @RequestBody Map<String, Integer> request) {
        Integer progress = request.get("progress");
        studentCourseService.updateProgress(id, progress);
        return ResponseEntity.ok().build();
    }
}

