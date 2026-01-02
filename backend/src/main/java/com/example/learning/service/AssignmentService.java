package com.example.learning.service;

import com.example.learning.entity.Assignment;
import com.example.learning.entity.Course;
import com.example.learning.entity.Submission;
import com.example.learning.entity.User;
import com.example.learning.repository.AssignmentRepository;
import com.example.learning.repository.CourseRepository;
import com.example.learning.repository.SubmissionRepository;
import com.example.learning.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class AssignmentService {
    private final AssignmentRepository assignmentRepository;
    private final CourseRepository courseRepository;
    private final SubmissionRepository submissionRepository;
    private final UserRepository userRepository;

    public List<Assignment> getAssignmentsByCourse(Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));
        return assignmentRepository.findByCourse(course);
    }

    public Optional<Assignment> getAssignmentById(Long id) {
        return assignmentRepository.findById(id);
    }

    @Transactional
    public Assignment createAssignment(Assignment assignment, Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));
        assignment.setCourse(course);
        return assignmentRepository.save(assignment);
    }

    @Transactional
    public Assignment updateAssignment(Long id, Assignment assignmentDetails) {
        Assignment assignment = assignmentRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("作业不存在"));
        assignment.setTitle(assignmentDetails.getTitle());
        assignment.setDescription(assignmentDetails.getDescription());
        assignment.setDeadline(assignmentDetails.getDeadline());
        return assignmentRepository.save(assignment);
    }

    @Transactional
    public void deleteAssignment(Long id) {
        assignmentRepository.deleteById(id);
    }

    @Transactional
    public Submission submitAssignment(Long assignmentId, Long studentId, String content, String fileUrl) {
        Assignment assignment = assignmentRepository.findById(assignmentId)
                .orElseThrow(() -> new RuntimeException("作业不存在"));
        User student = userRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("学生不存在"));

        Optional<Submission> existing = submissionRepository.findByAssignmentAndStudent(assignment, student);
        if (existing.isPresent()) {
            Submission submission = existing.get();
            submission.setContent(content);
            submission.setFileUrl(fileUrl);
            submission.setSubmitTime(LocalDateTime.now());
            submission.setStatus(Submission.SubmissionStatus.SUBMITTED);
            return submissionRepository.save(submission);
        }

        Submission submission = new Submission();
        submission.setAssignment(assignment);
        submission.setStudent(student);
        submission.setContent(content);
        submission.setFileUrl(fileUrl);
        return submissionRepository.save(submission);
    }

    @Transactional
    public Submission gradeSubmission(Long submissionId, Integer score, String comment) {
        Submission submission = submissionRepository.findById(submissionId)
                .orElseThrow(() -> new RuntimeException("提交不存在"));
        submission.setScore(score);
        submission.setComment(comment);
        submission.setStatus(Submission.SubmissionStatus.GRADED);
        submission.setGradeTime(LocalDateTime.now());
        return submissionRepository.save(submission);
    }

    public List<Submission> getSubmissionsByAssignment(Long assignmentId) {
        try {
            Assignment assignment = assignmentRepository.findById(assignmentId)
                    .orElseThrow(() -> new RuntimeException("作业不存在"));
            List<Submission> submissions = submissionRepository.findByAssignment(assignment);
            // 过滤掉无效的记录（student或assignment为null的记录）
            return submissions.stream()
                    .filter(s -> {
                        try {
                            return s.getStudent() != null && s.getAssignment() != null;
                        } catch (Exception e) {
                            // 如果访问关联对象时出错，跳过这条记录
                            return false;
                        }
                    })
                    .collect(Collectors.toList());
        } catch (Exception e) {
            // 记录错误并返回空列表，避免抛出异常
            System.err.println("获取提交列表时出错: " + e.getMessage());
            e.printStackTrace();
            return new java.util.ArrayList<>();
        }
    }

    public List<Submission> getSubmissionsByStudent(Long studentId) {
        try {
            User student = userRepository.findById(studentId)
                    .orElseThrow(() -> new RuntimeException("学生不存在"));
            List<Submission> submissions = submissionRepository.findByStudent(student);
            // 过滤掉无效的记录
            return submissions.stream()
                    .filter(s -> {
                        try {
                            return s.getAssignment() != null;
                        } catch (Exception e) {
                            // 如果访问关联对象时出错，跳过这条记录
                            return false;
                        }
                    })
                    .collect(Collectors.toList());
        } catch (Exception e) {
            // 记录错误并返回空列表，避免抛出异常
            System.err.println("获取学生提交列表时出错: " + e.getMessage());
            e.printStackTrace();
            return new java.util.ArrayList<>();
        }
    }
}

