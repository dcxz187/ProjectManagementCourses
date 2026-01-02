package com.example.learning.entity;

import lombok.Data;
import org.hibernate.annotations.NotFound;
import org.hibernate.annotations.NotFoundAction;
import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "submissions")
@Data
public class Submission {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "assignment_id", nullable = false)
    @NotFound(action = NotFoundAction.IGNORE)
    private Assignment assignment;

    @ManyToOne
    @JoinColumn(name = "student_id", nullable = false)
    @NotFound(action = NotFoundAction.IGNORE)
    private User student;

    @Column(columnDefinition = "TEXT")
    private String content;

    private String fileUrl;
    private Integer score;
    private String comment;

    @Enumerated(EnumType.STRING)
    private SubmissionStatus status; // SUBMITTED, GRADED

    private LocalDateTime submitTime;
    private LocalDateTime gradeTime;

    @PrePersist
    protected void onCreate() {
        submitTime = LocalDateTime.now();
        status = SubmissionStatus.SUBMITTED;
    }

    public enum SubmissionStatus {
        SUBMITTED, GRADED
    }
}

