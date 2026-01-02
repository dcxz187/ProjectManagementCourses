package com.example.learning.repository;

import com.example.learning.entity.Submission;
import com.example.learning.entity.Assignment;
import com.example.learning.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface SubmissionRepository extends JpaRepository<Submission, Long> {
    Optional<Submission> findByAssignmentAndStudent(Assignment assignment, User student);
    List<Submission> findByAssignment(Assignment assignment);
    List<Submission> findByStudent(User student);
}

