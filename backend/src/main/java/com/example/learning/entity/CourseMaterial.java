package com.example.learning.entity;

import lombok.Data;
import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "course_materials")
@Data
public class CourseMaterial {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "course_id", nullable = false)
    private Course course;

    @ManyToOne
    @JoinColumn(name = "chapter_id")
    private Chapter chapter;

    @Column(nullable = false)
    private String fileName;

    @Column(nullable = false)
    private String fileUrl;

    private String fileType; // VIDEO, DOCUMENT, IMAGE, etc.
    private Long fileSize; // 文件大小（字节）
    private LocalDateTime uploadTime;

    @ManyToOne
    @JoinColumn(name = "uploader_id")
    private User uploader;

    @PrePersist
    protected void onCreate() {
        uploadTime = LocalDateTime.now();
    }
}

