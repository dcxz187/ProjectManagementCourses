package com.example.learning.entity;

import lombok.Data;
import org.hibernate.annotations.NotFound;
import org.hibernate.annotations.NotFoundAction;
import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "student_courses")
@Data
public class StudentCourse {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "student_id", nullable = false)
    @NotFound(action = NotFoundAction.IGNORE)
    private User student;

    @ManyToOne
    @JoinColumn(name = "course_id", nullable = false)
    @NotFound(action = NotFoundAction.IGNORE)
    private Course course;

    private Integer progress; // 学习进度 0-100
    private LocalDateTime enrollTime;
    private LocalDateTime lastStudyTime;

    @PrePersist
    protected void onCreate() {
        enrollTime = LocalDateTime.now();
        progress = 0;
    }
}

