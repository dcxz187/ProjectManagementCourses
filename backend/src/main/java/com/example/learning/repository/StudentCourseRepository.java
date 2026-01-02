package com.example.learning.repository;

import com.example.learning.entity.StudentCourse;
import com.example.learning.entity.User;
import com.example.learning.entity.Course;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;
import java.util.List;

@Repository
public interface StudentCourseRepository extends JpaRepository<StudentCourse, Long> {
    Optional<StudentCourse> findByStudentAndCourse(User student, Course course);
    List<StudentCourse> findByStudent(User student);
    List<StudentCourse> findByCourse(Course course);
}

