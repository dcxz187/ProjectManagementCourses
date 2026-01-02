package com.example.learning.repository;

import com.example.learning.entity.ExamQuestion;
import com.example.learning.entity.Exam;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface ExamQuestionRepository extends JpaRepository<ExamQuestion, Long> {
    List<ExamQuestion> findByExamOrderByOrderIndex(Exam exam);
    void deleteByExam(Exam exam);
}

