package com.example.learning.service;

import com.example.learning.entity.*;
import com.example.learning.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class ExamService {
    private final ExamRepository examRepository;
    private final ExamQuestionRepository questionRepository;
    private final ExamSubmissionRepository submissionRepository;
    private final ExamAnswerRepository answerRepository;
    private final CourseRepository courseRepository;
    private final UserRepository userRepository;

    public List<Exam> getExamsByCourse(Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));
        return examRepository.findByCourse(course);
    }

    public Optional<Exam> getExamById(Long id) {
        return examRepository.findById(id);
    }

    @Transactional
    public Exam createExam(Exam exam, Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));
        exam.setCourse(course);
        return examRepository.save(exam);
    }

    @Transactional
    public ExamQuestion addQuestion(Long examId, ExamQuestion question) {
        Exam exam = examRepository.findById(examId)
                .orElseThrow(() -> new RuntimeException("考试不存在"));
        question.setExam(exam);
        return questionRepository.save(question);
    }

    public List<ExamQuestion> getQuestionsByExam(Long examId) {
        Exam exam = examRepository.findById(examId)
                .orElseThrow(() -> new RuntimeException("考试不存在"));
        return questionRepository.findByExamOrderByOrderIndex(exam);
    }

    @Transactional
    public ExamSubmission startExam(Long examId, Long studentId) {
        Exam exam = examRepository.findById(examId)
                .orElseThrow(() -> new RuntimeException("考试不存在"));
        User student = userRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("学生不存在"));

        Optional<ExamSubmission> existing = submissionRepository.findByExamAndStudent(exam, student);
        if (existing.isPresent()) {
            return existing.get();
        }

        ExamSubmission submission = new ExamSubmission();
        submission.setExam(exam);
        submission.setStudent(student);
        submission.setTotalScore(exam.getTotalScore());
        return submissionRepository.save(submission);
    }

    @Transactional
    public ExamSubmission submitExam(Long submissionId, Map<Long, String> answers) {
        ExamSubmission submission = submissionRepository.findById(submissionId)
                .orElseThrow(() -> new RuntimeException("提交不存在"));

        Exam exam = submission.getExam();
        List<ExamQuestion> questions = questionRepository.findByExamOrderByOrderIndex(exam);

        int totalScore = 0;
        for (ExamQuestion question : questions) {
            String studentAnswer = answers.get(question.getId());
            if (studentAnswer == null) {
                studentAnswer = "";
            }

            ExamAnswer examAnswer = new ExamAnswer();
            examAnswer.setExamSubmission(submission);
            examAnswer.setQuestion(question);
            examAnswer.setAnswer(studentAnswer);

            boolean isCorrect = question.getCorrectAnswer().equalsIgnoreCase(studentAnswer.trim());
            examAnswer.setIsCorrect(isCorrect);
            examAnswer.setScore(isCorrect ? question.getScore() : 0);
            totalScore += examAnswer.getScore();

            answerRepository.save(examAnswer);
        }

        submission.setScore(totalScore);
        submission.setStatus(ExamSubmission.ExamStatus.SUBMITTED);
        submission.setSubmitTime(LocalDateTime.now());
        return submissionRepository.save(submission);
    }

    public List<ExamSubmission> getSubmissionsByExam(Long examId) {
        Exam exam = examRepository.findById(examId)
                .orElseThrow(() -> new RuntimeException("考试不存在"));
        return submissionRepository.findByExam(exam);
    }

    public List<ExamSubmission> getSubmissionsByStudent(Long studentId) {
        User student = userRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("学生不存在"));
        return submissionRepository.findByStudent(student);
    }
}

