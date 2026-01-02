package com.example.learning.repository;

import com.example.learning.entity.CourseMaterial;
import com.example.learning.entity.Course;
import com.example.learning.entity.Chapter;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface CourseMaterialRepository extends JpaRepository<CourseMaterial, Long> {
    List<CourseMaterial> findByCourse(Course course);
    List<CourseMaterial> findByChapter(Chapter chapter);
}

