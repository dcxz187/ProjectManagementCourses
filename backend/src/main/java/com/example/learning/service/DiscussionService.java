package com.example.learning.service;

import com.example.learning.entity.Discussion;
import com.example.learning.entity.DiscussionReply;
import com.example.learning.entity.Course;
import com.example.learning.entity.User;
import com.example.learning.repository.DiscussionRepository;
import com.example.learning.repository.DiscussionReplyRepository;
import com.example.learning.repository.CourseRepository;
import com.example.learning.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class DiscussionService {
    private final DiscussionRepository discussionRepository;
    private final DiscussionReplyRepository replyRepository;
    private final CourseRepository courseRepository;
    private final UserRepository userRepository;

    public List<Discussion> getDiscussionsByCourse(Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));
        return discussionRepository.findByCourseOrderByCreateTimeDesc(course);
    }

    @Transactional
    public Discussion createDiscussion(Long courseId, Long userId, String title, String content) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("课程不存在"));
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("用户不存在"));

        Discussion discussion = new Discussion();
        discussion.setCourse(course);
        discussion.setUser(user);
        discussion.setTitle(title);
        discussion.setContent(content);
        return discussionRepository.save(discussion);
    }

    @Transactional
    public DiscussionReply replyDiscussion(Long discussionId, Long userId, String content) {
        Discussion discussion = discussionRepository.findById(discussionId)
                .orElseThrow(() -> new RuntimeException("讨论不存在"));
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("用户不存在"));

        DiscussionReply reply = new DiscussionReply();
        reply.setDiscussion(discussion);
        reply.setUser(user);
        reply.setContent(content);

        // 更新回复数
        discussion.setReplyCount(discussion.getReplyCount() + 1);
        discussionRepository.save(discussion);

        return replyRepository.save(reply);
    }

    public List<DiscussionReply> getRepliesByDiscussion(Long discussionId) {
        Discussion discussion = discussionRepository.findById(discussionId)
                .orElseThrow(() -> new RuntimeException("讨论不存在"));
        return replyRepository.findByDiscussionOrderByCreateTime(discussion);
    }
}

