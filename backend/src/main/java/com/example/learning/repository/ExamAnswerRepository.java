package com.example.learning.repository;

import com.example.learning.entity.ExamAnswer;
import com.example.learning.entity.ExamSubmission;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface ExamAnswerRepository extends JpaRepository<ExamAnswer, Long> {
    List<ExamAnswer> findByExamSubmission(ExamSubmission examSubmission);
}

