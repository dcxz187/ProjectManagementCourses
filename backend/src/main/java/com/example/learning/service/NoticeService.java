package com.example.learning.service;

import com.example.learning.entity.Notice;
import com.example.learning.entity.User;
import com.example.learning.repository.NoticeRepository;
import com.example.learning.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class NoticeService {
    private final NoticeRepository noticeRepository;
    private final UserRepository userRepository;

    public List<Notice> getAllNotices() {
        return noticeRepository.findAllByOrderByCreateTimeDesc();
    }

    public Optional<Notice> getNoticeById(Long id) {
        return noticeRepository.findById(id);
    }

    @Transactional
    public Notice createNotice(Notice notice, Long publisherId) {
        User publisher = userRepository.findById(publisherId)
                .orElseThrow(() -> new RuntimeException("用户不存在"));
        notice.setPublisher(publisher);
        return noticeRepository.save(notice);
    }

    @Transactional
    public Notice updateNotice(Long id, Notice noticeDetails) {
        Notice notice = noticeRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("公告不存在"));
        notice.setTitle(noticeDetails.getTitle());
        notice.setContent(noticeDetails.getContent());
        return noticeRepository.save(notice);
    }

    @Transactional
    public void deleteNotice(Long id) {
        noticeRepository.deleteById(id);
    }
}

