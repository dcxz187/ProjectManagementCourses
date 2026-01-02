package com.example.learning.controller;

import com.example.learning.entity.Discussion;
import com.example.learning.entity.DiscussionReply;
import com.example.learning.service.DiscussionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/discussions")
@RequiredArgsConstructor
@CrossOrigin
public class DiscussionController {
    private final DiscussionService discussionService;

    @GetMapping("/course/{courseId}")
    public ResponseEntity<List<Discussion>> getDiscussionsByCourse(@PathVariable Long courseId) {
        return ResponseEntity.ok(discussionService.getDiscussionsByCourse(courseId));
    }

    @PostMapping
    public ResponseEntity<Discussion> createDiscussion(@RequestBody Map<String, Object> request) {
        Long courseId = Long.valueOf(request.get("courseId").toString());
        Long userId = Long.valueOf(request.get("userId").toString());
        String title = (String) request.get("title");
        String content = (String) request.get("content");
        return ResponseEntity.ok(discussionService.createDiscussion(courseId, userId, title, content));
    }

    @PostMapping("/{discussionId}/reply")
    public ResponseEntity<DiscussionReply> replyDiscussion(
            @PathVariable Long discussionId,
            @RequestBody Map<String, Object> request) {
        Long userId = Long.valueOf(request.get("userId").toString());
        String content = (String) request.get("content");
        return ResponseEntity.ok(discussionService.replyDiscussion(discussionId, userId, content));
    }

    @GetMapping("/{discussionId}/replies")
    public ResponseEntity<List<DiscussionReply>> getRepliesByDiscussion(@PathVariable Long discussionId) {
        return ResponseEntity.ok(discussionService.getRepliesByDiscussion(discussionId));
    }
}

