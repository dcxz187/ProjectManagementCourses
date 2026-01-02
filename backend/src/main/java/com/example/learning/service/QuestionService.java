package com.example.learning.service;

import com.example.learning.entity.Question;
import com.example.learning.entity.Course;
import com.example.learning.entity.User;
import com.example.learning.repository.QuestionRepository;
import com.example.learning.repository.CourseRepository;
import com.example.learning.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class QuestionService {
    private final QuestionRepository questionRepository;
    private final CourseRepository courseRepository;
    private final UserRepository userRepository;

    public List<Question> getQuestionsByCourse(Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));
        return questionRepository.findByCourse(course);
    }

    public List<Question> getPendingQuestions(Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));
        return questionRepository.findByCourseAndStatus(course, Question.QuestionStatus.PENDING);
    }

    @Transactional
    public Question askQuestion(Long courseId, Long studentId, String title, String content) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));
        User student = userRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("学生不存在"));

        Question question = new Question();
        question.setCourse(course);
        question.setStudent(student);
        question.setTitle(title);
        question.setContent(content);
        return questionRepository.save(question);
    }

    @Transactional
    public Question answerQuestion(Long questionId, Long teacherId, String answer) {
        Question question = questionRepository.findById(questionId)
                .orElseThrow(() -> new RuntimeException("问题不存在"));
        User teacher = userRepository.findById(teacherId)
                .orElseThrow(() -> new RuntimeException("教师不存在"));

        question.setTeacher(teacher);
        question.setAnswer(answer);
        question.setStatus(Question.QuestionStatus.ANSWERED);
        question.setAnswerTime(LocalDateTime.now());
        return questionRepository.save(question);
    }

    public List<Question> getQuestionsByStudent(Long studentId) {
        User student = userRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("学生不存在"));
        return questionRepository.findByStudent(student);
    }

    public List<Question> getQuestionsByTeacher(Long teacherId) {
        User teacher = userRepository.findById(teacherId)
                .orElseThrow(() -> new RuntimeException("教师不存在"));
        return questionRepository.findByTeacher(teacher);
    }
}

