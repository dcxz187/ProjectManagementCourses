package com.example.learning.controller;

import com.example.learning.entity.Note;
import com.example.learning.service.NoteService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/notes")
@RequiredArgsConstructor
@CrossOrigin
public class NoteController {
    private final NoteService noteService;

    @GetMapping("/student/{studentId}")
    public ResponseEntity<List<Note>> getNotesByStudent(@PathVariable Long studentId) {
        return ResponseEntity.ok(noteService.getNotesByStudent(studentId));
    }

    @GetMapping("/student/{studentId}/course/{courseId}")
    public ResponseEntity<List<Note>> getNotesByStudentAndCourse(
            @PathVariable Long studentId,
            @PathVariable Long courseId) {
        return ResponseEntity.ok(noteService.getNotesByStudentAndCourse(studentId, courseId));
    }

    @PostMapping
    public ResponseEntity<Note> createNote(@RequestBody Note note, @RequestParam Long studentId) {
        return ResponseEntity.ok(noteService.createNote(note, studentId));
    }

    @PutMapping("/{id}")
    public ResponseEntity<Note> updateNote(@PathVariable Long id, @RequestBody Note note) {
        return ResponseEntity.ok(noteService.updateNote(id, note));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteNote(@PathVariable Long id) {
        noteService.deleteNote(id);
        return ResponseEntity.ok().build();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Note> getNoteById(@PathVariable Long id) {
        return noteService.getNoteById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }
}

