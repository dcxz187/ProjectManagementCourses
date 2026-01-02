package com.example.learning.controller;

import com.example.learning.entity.Exam;
import com.example.learning.entity.ExamQuestion;
import com.example.learning.entity.ExamSubmission;
import com.example.learning.service.ExamService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/exams")
@RequiredArgsConstructor
@CrossOrigin
public class ExamController {
    private final ExamService examService;

    @GetMapping("/course/{courseId}")
    public ResponseEntity<List<Exam>> getExamsByCourse(@PathVariable Long courseId) {
        return ResponseEntity.ok(examService.getExamsByCourse(courseId));
    }

    @GetMapping("/{id}")
    public ResponseEntity<Exam> getExamById(@PathVariable Long id) {
        return examService.getExamById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Exam> createExam(@RequestBody Map<String, Object> request) {
        Long courseId = Long.valueOf(request.get("courseId").toString());
        Exam exam = new Exam();
        exam.setTitle((String) request.get("title"));
        exam.setDescription((String) request.get("description"));
        if (request.get("duration") != null) {
            exam.setDuration(Integer.valueOf(request.get("duration").toString()));
        }
        if (request.get("totalScore") != null) {
            exam.setTotalScore(Integer.valueOf(request.get("totalScore").toString()));
        }
        return ResponseEntity.ok(examService.createExam(exam, courseId));
    }

    @PostMapping("/{examId}/questions")
    public ResponseEntity<ExamQuestion> addQuestion(
            @PathVariable Long examId,
            @RequestBody ExamQuestion question) {
        return ResponseEntity.ok(examService.addQuestion(examId, question));
    }

    @GetMapping("/{examId}/questions")
    public ResponseEntity<List<ExamQuestion>> getQuestionsByExam(@PathVariable Long examId) {
        return ResponseEntity.ok(examService.getQuestionsByExam(examId));
    }

    @PostMapping("/{examId}/start")
    public ResponseEntity<ExamSubmission> startExam(
            @PathVariable Long examId,
            @RequestBody Map<String, Object> request) {
        Long studentId = Long.valueOf(request.get("studentId").toString());
        return ResponseEntity.ok(examService.startExam(examId, studentId));
    }

    @PostMapping("/submissions/{submissionId}/submit")
    public ResponseEntity<ExamSubmission> submitExam(
            @PathVariable Long submissionId,
            @RequestBody Map<String, Object> request) {
        @SuppressWarnings("unchecked")
        Map<Long, String> answers = (Map<Long, String>) request.get("answers");
        return ResponseEntity.ok(examService.submitExam(submissionId, answers));
    }

    @GetMapping("/{examId}/submissions")
    public ResponseEntity<List<ExamSubmission>> getSubmissionsByExam(@PathVariable Long examId) {
        return ResponseEntity.ok(examService.getSubmissionsByExam(examId));
    }

    @GetMapping("/student/{studentId}/submissions")
    public ResponseEntity<List<ExamSubmission>> getSubmissionsByStudent(@PathVariable Long studentId) {
        return ResponseEntity.ok(examService.getSubmissionsByStudent(studentId));
    }
}

