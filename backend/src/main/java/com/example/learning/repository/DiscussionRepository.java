package com.example.learning.repository;

import com.example.learning.entity.Discussion;
import com.example.learning.entity.Course;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface DiscussionRepository extends JpaRepository<Discussion, Long> {
    List<Discussion> findByCourseOrderByCreateTimeDesc(Course course);
}

