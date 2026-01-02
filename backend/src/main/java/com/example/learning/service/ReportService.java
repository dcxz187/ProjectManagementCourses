package com.example.learning.service;

import com.example.learning.entity.*;
import com.example.learning.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ReportService {
    private final StudentCourseRepository studentCourseRepository;
    private final SubmissionRepository submissionRepository;
    private final ExamSubmissionRepository examSubmissionRepository;
    private final UserRepository userRepository;
    private final CourseRepository courseRepository;

    public Map<String, Object> getStudentProgressReport(Long studentId) {
        User student = userRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("学生不存在"));

        List<StudentCourse> studentCourses = studentCourseRepository.findByStudent(student);
        
        // 过滤掉无效的记录
        List<StudentCourse> validStudentCourses = studentCourses.stream()
                .filter(sc -> sc.getCourse() != null)
                .collect(Collectors.toList());
        
        Map<String, Object> report = new HashMap<>();
        report.put("studentId", studentId);
        report.put("studentName", student.getRealName());
        report.put("totalCourses", validStudentCourses.size());
        
        int totalProgress = 0;
        for (StudentCourse sc : validStudentCourses) {
            totalProgress += sc.getProgress() != null ? sc.getProgress() : 0;
        }
        report.put("averageProgress", validStudentCourses.isEmpty() ? 0 : totalProgress / validStudentCourses.size());
        
        // 作业统计
        List<Submission> submissions = submissionRepository.findByStudent(student);
        long submittedCount = submissions.size();
        long gradedCount = submissions.stream()
                .filter(s -> s.getStatus() == Submission.SubmissionStatus.GRADED).count();
        
        report.put("totalAssignments", submittedCount);
        report.put("gradedAssignments", gradedCount);
        
        // 考试统计
        List<ExamSubmission> examSubmissions = examSubmissionRepository.findByStudent(student);
        report.put("totalExams", examSubmissions.size());
        
        int totalExamScore = 0;
        int totalExamTotalScore = 0;
        for (ExamSubmission es : examSubmissions) {
            if (es.getScore() != null && es.getTotalScore() != null) {
                totalExamScore += es.getScore();
                totalExamTotalScore += es.getTotalScore();
            }
        }
        report.put("averageExamScore", totalExamTotalScore > 0 ? 
                (double) totalExamScore / totalExamTotalScore * 100 : 0);
        
        return report;
    }

    public Map<String, Object> getCourseLearningReport(Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));

        List<StudentCourse> studentCourses = studentCourseRepository.findByCourse(course);
        
        // 过滤掉无效的记录（student或course为null的记录）
        List<StudentCourse> validStudentCourses = studentCourses.stream()
                .filter(sc -> sc.getStudent() != null && sc.getCourse() != null)
                .collect(Collectors.toList());
        
        Map<String, Object> report = new HashMap<>();
        report.put("courseId", courseId);
        report.put("courseTitle", course.getTitle());
        report.put("totalStudents", validStudentCourses.size());
        
        int totalProgress = 0;
        for (StudentCourse sc : validStudentCourses) {
            totalProgress += sc.getProgress() != null ? sc.getProgress() : 0;
        }
        report.put("averageProgress", validStudentCourses.isEmpty() ? 0 : totalProgress / validStudentCourses.size());
        
        // 学习进度分布
        long completed = validStudentCourses.stream()
                .filter(sc -> sc.getProgress() != null && sc.getProgress() >= 100).count();
        long inProgress = validStudentCourses.stream()
                .filter(sc -> sc.getProgress() != null && sc.getProgress() > 0 && sc.getProgress() < 100).count();
        long notStarted = validStudentCourses.stream()
                .filter(sc -> sc.getProgress() == null || sc.getProgress() == 0).count();
        
        report.put("completed", completed);
        report.put("inProgress", inProgress);
        report.put("notStarted", notStarted);
        
        return report;
    }
}

