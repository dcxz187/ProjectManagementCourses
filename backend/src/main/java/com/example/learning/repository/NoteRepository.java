package com.example.learning.repository;

import com.example.learning.entity.Note;
import com.example.learning.entity.User;
import com.example.learning.entity.Course;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface NoteRepository extends JpaRepository<Note, Long> {
    List<Note> findByStudent(User student);
    List<Note> findByStudentAndCourse(User student, Course course);
}

