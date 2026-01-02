package com.example.learning.repository;

import com.example.learning.entity.ExamSubmission;
import com.example.learning.entity.Exam;
import com.example.learning.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface ExamSubmissionRepository extends JpaRepository<ExamSubmission, Long> {
    List<ExamSubmission> findByExam(Exam exam);
    List<ExamSubmission> findByStudent(User student);
    Optional<ExamSubmission> findByExamAndStudent(Exam exam, User student);
}

