package com.example.learning.repository;

import com.example.learning.entity.DiscussionReply;
import com.example.learning.entity.Discussion;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface DiscussionReplyRepository extends JpaRepository<DiscussionReply, Long> {
    List<DiscussionReply> findByDiscussionOrderByCreateTime(Discussion discussion);
}

