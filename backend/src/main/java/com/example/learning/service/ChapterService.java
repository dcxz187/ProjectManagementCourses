package com.example.learning.service;

import com.example.learning.entity.Chapter;
import com.example.learning.entity.Course;
import com.example.learning.repository.ChapterRepository;
import com.example.learning.repository.CourseRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class ChapterService {
    private final ChapterRepository chapterRepository;
    private final CourseRepository courseRepository;

    public List<Chapter> getChaptersByCourse(Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));
        return chapterRepository.findByCourseOrderByOrderIndex(course);
    }

    public Optional<Chapter> getChapterById(Long id) {
        return chapterRepository.findById(id);
    }

    @Transactional
    public Chapter createChapter(Chapter chapter, Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));
        chapter.setCourse(course);
        return chapterRepository.save(chapter);
    }

    @Transactional
    public Chapter updateChapter(Long id, Chapter chapterDetails) {
        Chapter chapter = chapterRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("章节不存在"));
        chapter.setTitle(chapterDetails.getTitle());
        chapter.setContent(chapterDetails.getContent());
        chapter.setVideoUrl(chapterDetails.getVideoUrl());
        chapter.setDocumentUrl(chapterDetails.getDocumentUrl());
        chapter.setOrderIndex(chapterDetails.getOrderIndex());
        return chapterRepository.save(chapter);
    }

    @Transactional
    public void deleteChapter(Long id) {
        chapterRepository.deleteById(id);
    }
}

