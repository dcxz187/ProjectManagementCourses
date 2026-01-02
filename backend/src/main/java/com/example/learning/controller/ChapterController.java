package com.example.learning.controller;

import com.example.learning.entity.Chapter;
import com.example.learning.service.ChapterService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/chapters")
@RequiredArgsConstructor
@CrossOrigin
public class ChapterController {
    private final ChapterService chapterService;

    @GetMapping("/course/{courseId}")
    public ResponseEntity<List<Chapter>> getChaptersByCourse(@PathVariable Long courseId) {
        return ResponseEntity.ok(chapterService.getChaptersByCourse(courseId));
    }

    @GetMapping("/{id}")
    public ResponseEntity<Chapter> getChapterById(@PathVariable Long id) {
        return chapterService.getChapterById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Chapter> createChapter(@RequestBody Map<String, Object> request) {
        Long courseId = Long.valueOf(request.get("courseId").toString());
        Chapter chapter = new Chapter();
        chapter.setTitle((String) request.get("title"));
        chapter.setContent((String) request.get("content"));
        chapter.setVideoUrl((String) request.get("videoUrl"));
        chapter.setDocumentUrl((String) request.get("documentUrl"));
        if (request.get("orderIndex") != null) {
            chapter.setOrderIndex(Integer.valueOf(request.get("orderIndex").toString()));
        }
        return ResponseEntity.ok(chapterService.createChapter(chapter, courseId));
    }

    @PutMapping("/{id}")
    public ResponseEntity<Chapter> updateChapter(@PathVariable Long id, @RequestBody Chapter chapter) {
        return ResponseEntity.ok(chapterService.updateChapter(id, chapter));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteChapter(@PathVariable Long id) {
        chapterService.deleteChapter(id);
        return ResponseEntity.ok().build();
    }
}

