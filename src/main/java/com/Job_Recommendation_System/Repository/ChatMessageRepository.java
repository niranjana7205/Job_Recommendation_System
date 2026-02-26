package com.Job_Recommendation_System.Repository;

import com.Job_Recommendation_System.Model.ChatMessage;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ChatMessageRepository extends JpaRepository<ChatMessage, Long> {

    // 🔹 Load full chat history
    List<ChatMessage> findByChatRequestIdOrderBySentAtAsc(Long chatRequestId);

}
