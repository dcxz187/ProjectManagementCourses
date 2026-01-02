package com.example.learning.entity;

import lombok.Data;
import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "questions")
@Data
public class Question {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "course_id", nullable = false)
    private Course course;

    @ManyToOne
    @JoinColumn(name = "student_id", nullable = false)
    private User student;

    @Column(nullable = false)
    private String title;

    @Column(columnDefinition = "TEXT", nullable = false)
    private String content;

    @ManyToOne
    @JoinColumn(name = "teacher_id")
    private User teacher; // 回答的教师

    @Column(columnDefinition = "TEXT")
    private String answer; // 教师回答

    @Enumerated(EnumType.STRING)
    private QuestionStatus status; // PENDING, ANSWERED

    private LocalDateTime createTime;
    private LocalDateTime answerTime;

    @PrePersist
    protected void onCreate() {
        createTime = LocalDateTime.now();
        status = QuestionStatus.PENDING;
    }

    public enum QuestionStatus {
        PENDING, ANSWERED
    }
}

