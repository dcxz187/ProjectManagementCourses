package com.example.learning.repository;

import com.example.learning.entity.Question;
import com.example.learning.entity.Course;
import com.example.learning.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface QuestionRepository extends JpaRepository<Question, Long> {
    List<Question> findByCourse(Course course);
    List<Question> findByStudent(User student);
    List<Question> findByTeacher(User teacher);
    List<Question> findByCourseAndStatus(Course course, Question.QuestionStatus status);
}

