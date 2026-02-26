package com.Job_Recommendation_System.Repository;

import com.Job_Recommendation_System.Model.ChatMessageDTO;
import com.Job_Recommendation_System.Model.ChatRequest;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ChatRequestRepository extends JpaRepository<ChatRequest, Long> {

    // 🔹 User side
    List<ChatRequest> findByUserId(Long userId);

    // 🔹 Company side
    List<ChatRequest> findByCompanyId(Long companyId);

    // 🔹 Accepted chats
    List<ChatRequest> findByStatus(String status);

    // 🔹 User accepted chats
    List<ChatRequest> findByUserIdAndStatus(Long userId, String status);

    // 🔹 Company accepted chats
    List<ChatRequest> findByCompanyIdAndStatus(Long companyId, String status);

    // 🔹 Prevent duplicate requests
    boolean existsByUserIdAndCompanyIdAndStatus(
            Long userId, Long companyId, String status
    );

}
