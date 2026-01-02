package com.example.learning.service;

import com.example.learning.entity.*;
import com.example.learning.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class StatisticsService {
    private final UserRepository userRepository;
    private final CourseRepository courseRepository;
    private final StudentCourseRepository studentCourseRepository;
    private final AssignmentRepository assignmentRepository;
    private final SubmissionRepository submissionRepository;
    private final ExamRepository examRepository;
    private final ExamSubmissionRepository examSubmissionRepository;
    private final DiscussionRepository discussionRepository;

    public Map<String, Object> getPlatformStatistics() {
        Map<String, Object> stats = new HashMap<>();
        
        // 用户统计
        long totalUsers = userRepository.count();
        long studentCount = userRepository.findAll().stream()
                .filter(u -> u.getRole() == User.Role.STUDENT).count();
        long teacherCount = userRepository.findAll().stream()
                .filter(u -> u.getRole() == User.Role.TEACHER).count();
        long adminCount = userRepository.findAll().stream()
                .filter(u -> u.getRole() == User.Role.ADMIN).count();

        // 课程统计
        long totalCourses = courseRepository.count();
        long publishedCourses = courseRepository.findAll().stream()
                .filter(c -> c.getStatus() == Course.CourseStatus.PUBLISHED).count();
        long totalEnrollments = studentCourseRepository.count();

        // 作业统计
        long totalAssignments = assignmentRepository.count();
        long totalSubmissions = submissionRepository.count();
        long gradedSubmissions = submissionRepository.findAll().stream()
                .filter(s -> s.getStatus() == Submission.SubmissionStatus.GRADED).count();

        // 考试统计
        long totalExams = examRepository.count();
        long totalExamSubmissions = examSubmissionRepository.count();

        // 讨论统计
        long totalDiscussions = discussionRepository.count();

        stats.put("totalUsers", totalUsers);
        stats.put("studentCount", studentCount);
        stats.put("teacherCount", teacherCount);
        stats.put("adminCount", adminCount);
        stats.put("totalCourses", totalCourses);
        stats.put("publishedCourses", publishedCourses);
        stats.put("totalEnrollments", totalEnrollments);
        stats.put("totalAssignments", totalAssignments);
        stats.put("totalSubmissions", totalSubmissions);
        stats.put("gradedSubmissions", gradedSubmissions);
        stats.put("totalExams", totalExams);
        stats.put("totalExamSubmissions", totalExamSubmissions);
        stats.put("totalDiscussions", totalDiscussions);

        return stats;
    }

    public Map<String, Object> getCourseStatistics(Long courseId) {
        Map<String, Object> stats = new HashMap<>();
        
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));

        long enrollments = studentCourseRepository.findByCourse(course).size();
        long assignments = assignmentRepository.findByCourse(course).size();
        long submissions = submissionRepository.findByAssignment(
                assignmentRepository.findByCourse(course).get(0)).size();

        stats.put("courseId", courseId);
        stats.put("courseTitle", course.getTitle());
        stats.put("enrollments", enrollments);
        stats.put("assignments", assignments);
        stats.put("submissions", submissions);

        return stats;
    }
}

