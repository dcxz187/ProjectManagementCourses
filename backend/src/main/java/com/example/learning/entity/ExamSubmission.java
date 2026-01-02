package com.example.learning.entity;

import lombok.Data;
import org.hibernate.annotations.NotFound;
import org.hibernate.annotations.NotFoundAction;
import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "exam_submissions")
@Data
public class ExamSubmission {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "exam_id", nullable = false)
    @NotFound(action = NotFoundAction.IGNORE)
    private Exam exam;

    @ManyToOne
    @JoinColumn(name = "student_id", nullable = false)
    @NotFound(action = NotFoundAction.IGNORE)
    private User student;

    private Integer score; // 得分
    private Integer totalScore; // 总分

    @Enumerated(EnumType.STRING)
    private ExamStatus status; // IN_PROGRESS, SUBMITTED, GRADED

    private LocalDateTime startTime;
    private LocalDateTime submitTime;
    private LocalDateTime gradeTime;

    @PrePersist
    protected void onCreate() {
        startTime = LocalDateTime.now();
        status = ExamStatus.IN_PROGRESS;
    }

    public enum ExamStatus {
        IN_PROGRESS, SUBMITTED, GRADED
    }
}

