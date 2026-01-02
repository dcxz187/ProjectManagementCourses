package com.example.learning.service;

import com.example.learning.entity.Course;
import com.example.learning.entity.StudentCourse;
import com.example.learning.entity.User;
import com.example.learning.repository.CourseRepository;
import com.example.learning.repository.StudentCourseRepository;
import com.example.learning.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class StudentCourseService {
    private final StudentCourseRepository studentCourseRepository;
    private final UserRepository userRepository;
    private final CourseRepository courseRepository;

    @Transactional
    public StudentCourse enrollCourse(Long studentId, Long courseId) {
        User student = userRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("学生不存在"));
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));

        Optional<StudentCourse> existing = studentCourseRepository.findByStudentAndCourse(student, course);
        if (existing.isPresent()) {
            throw new RuntimeException("已经报名该课程");
        }

        StudentCourse studentCourse = new StudentCourse();
        studentCourse.setStudent(student);
        studentCourse.setCourse(course);

        course.setStudentCount(course.getStudentCount() + 1);
        courseRepository.save(course);

        return studentCourseRepository.save(studentCourse);
    }

    public List<StudentCourse> getStudentCourses(Long studentId) {
        User student = userRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("学生不存在"));
        return studentCourseRepository.findByStudent(student);
    }

    @Transactional
    public void updateProgress(Long studentCourseId, Integer progress) {
        StudentCourse studentCourse = studentCourseRepository.findById(studentCourseId)
                .orElseThrow(() -> new RuntimeException("学习记录不存在"));
        studentCourse.setProgress(progress);
        studentCourse.setLastStudyTime(java.time.LocalDateTime.now());
        studentCourseRepository.save(studentCourse);
    }
}

