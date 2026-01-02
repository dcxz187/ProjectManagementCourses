package com.example.learning.repository;

import com.example.learning.entity.Chapter;
import com.example.learning.entity.Course;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface ChapterRepository extends JpaRepository<Chapter, Long> {
    List<Chapter> findByCourseOrderByOrderIndex(Course course);
    void deleteByCourse(Course course);
}
