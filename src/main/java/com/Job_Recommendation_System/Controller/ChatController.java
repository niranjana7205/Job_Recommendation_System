package com.Job_Recommendation_System.Controller;

import com.Job_Recommendation_System.Model.*;
import com.Job_Recommendation_System.Repository.ChatMessageRepository;
import com.Job_Recommendation_System.Repository.ChatRequestRepository;
import com.Job_Recommendation_System.Repository.CompanyRepository;
import com.Job_Recommendation_System.Repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.SendTo;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class ChatController {

    @Autowired
    private ChatMessageRepository chatMessageRepository;

    @Autowired
    private ChatRequestRepository chatRequestRepository;

    @Autowired
    private SimpMessagingTemplate messagingTemplate;

    @Autowired
    UserRepository userRepository;

    @Autowired
    CompanyRepository companyRepository;

    @MessageMapping("/sendMessage")
    @SendTo("/topic/chat")
    public ChatMessage send(ChatMessageDTO dto) {

        // 1️⃣ Fetch ChatRequest entity
        ChatRequest request = chatRequestRepository
                .findById(dto.getChatRequestId())
                .orElseThrow(() -> new RuntimeException("Chat request not found"));

        if (!"ACCEPTED".equals(request.getStatus())) {
            throw new RuntimeException("Chat not allowed");
        }

        // 2️⃣ Map DTO → Entity
        ChatMessage msg = new ChatMessage();
        msg.setChatRequest(request);       // ✅ entity relationship
        msg.setSenderType(dto.getSenderType());
        msg.setSenderName(dto.getSenderName());
        msg.setMessage(dto.getMessage());
        msg.setSentAt(new Date());

        // 3️⃣ Save the entity (not DTO!)
        chatMessageRepository.save(msg);

        return msg;
    }


    // 🔹 Show all companies to user
    @GetMapping("/User_Chat_Requests")
    public String viewCompanies(HttpSession session, Model model) {

        Long userId = (Long) session.getAttribute("User_id");

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        List<Company> companies = companyRepository.findAll();

        // 🔹 Fetch all chat requests of this user
        List<ChatRequest> requests =
                chatRequestRepository.findByUserId(userId);

        // 🔹 Map: companyId -> ChatRequest
        Map<Long, ChatRequest> requestMap = new HashMap<>();
        for (ChatRequest cr : requests) {
            requestMap.put(cr.getCompany().getId(), cr);
        }

        model.addAttribute("companies", companies);
        model.addAttribute("requestMap", requestMap);

        return "User_Chat_Requests";
    }



    @PostMapping("/requestChat")
    public String requestChat(
            @RequestParam Long companyId,
            HttpSession session
    ) {
        Long userId = (Long) session.getAttribute("User_id");

        if (userId == null) {
            throw new RuntimeException("User not logged in");
        }

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        Company company = companyRepository.findById(companyId)
                .orElseThrow(() -> new RuntimeException("Company not found"));

        // 🔒 Prevent duplicate request
        boolean alreadyRequested = chatRequestRepository
                .existsByUserIdAndCompanyIdAndStatus(userId, companyId, "PENDING");

        if (!alreadyRequested) {
            ChatRequest request = new ChatRequest();
            request.setUser(user);
            request.setCompany(company);
            request.setRequestedBy("USER");
            request.setStatus("PENDING");
            request.setRequestedDate(new Date());

            chatRequestRepository.save(request);
        }

        return "redirect:/User_Chat_Requests";
    }

    @GetMapping("/Company_Chat_Requests")
    public String companyChatRequests(HttpSession session, Model model) {

        Long companyId = (Long) session.getAttribute("Company_id");

        if (companyId == null) {
            throw new RuntimeException("Company not logged in");
        }

        List<ChatRequest> requests = chatRequestRepository
                .findByCompanyId(companyId);

        model.addAttribute("requests", requests);

        return "Company_Chat_Requests";
    }

    @PostMapping("/updateChatRequestStatus")
    public String updateChatRequestStatus(
            @RequestParam Long requestId,
            @RequestParam String action
    ) {
        ChatRequest request = chatRequestRepository.findById(requestId)
                .orElseThrow(() -> new RuntimeException("Request not found"));

        if ("accept".equalsIgnoreCase(action)) {
            request.setStatus("ACCEPTED");
            request.setAcceptedDate(new Date());
        } else if ("reject".equalsIgnoreCase(action)) {
            request.setStatus("REJECTED");
        }

        chatRequestRepository.save(request);

        return "redirect:/Company_Chat_Requests";
    }
    @GetMapping("/userchat/{chatRequestId}")
    public String userChat(@PathVariable Long chatRequestId,
                           HttpSession session,
                           Model model) {

        Long userId = (Long) session.getAttribute("User_id");

        if (userId == null) {
            throw new RuntimeException("User not logged in");
        }

        ChatRequest chatRequest = chatRequestRepository.findById(chatRequestId)
                .orElseThrow(() -> new RuntimeException("ChatRequest not found"));

        // ✅ Ensure chat belongs to logged-in user
        if (!chatRequest.getUser().getId().equals(userId)) {
            throw new RuntimeException("Access Denied");
        }

        // ✅ Ensure chat is accepted
        if (!"ACCEPTED".equals(chatRequest.getStatus())) {
            throw new RuntimeException("Chat not accepted yet");
        }

        List<ChatMessage> messages =
                chatMessageRepository.findByChatRequestIdOrderBySentAtAsc(chatRequestId);

        model.addAttribute("chatRequest", chatRequest);
        model.addAttribute("messages", messages);
        model.addAttribute("chatRequestId", chatRequestId);

        return "Chat_Page"; // USER JSP
    }



    @MessageMapping("/chat.send")
    public void sendMessage(ChatMessageDTO dto) {

        ChatRequest chatRequest = chatRequestRepository
                .findById(dto.getChatRequestId())
                .orElseThrow(() -> new RuntimeException("ChatRequest not found"));

        if (!"ACCEPTED".equals(chatRequest.getStatus())) {
            throw new RuntimeException("Chat not accepted");
        }

        ChatMessage message = new ChatMessage();
        message.setChatRequest(chatRequest);
        message.setSenderId(dto.getSenderId());
        message.setSenderType(dto.getSenderType());

        // ✅ SET NAME FROM DB (NOT SESSION)
        String senderName = "USER".equals(dto.getSenderType())
                ? chatRequest.getUser().getFullname()
                : chatRequest.getCompany().getCompanyName();

        message.setSenderName(senderName);

        message.setMessage(dto.getMessage());
        message.setSentAt(new Date());

        ChatMessage savedMessage = chatMessageRepository.save(message);

        messagingTemplate.convertAndSend(
                "/topic/chat/" + dto.getChatRequestId(),
                savedMessage
        );
    }


    @GetMapping("/companychat/{chatRequestId}")

    public String companyChat(@PathVariable Long chatRequestId,
                              HttpSession session,
                              Model model) {

        Long companyId = (Long) session.getAttribute("Company_id");

        ChatRequest chatRequest = chatRequestRepository.findById(chatRequestId)
                .orElseThrow(() -> new RuntimeException("ChatRequest not found"));

        if (!chatRequest.getCompany().getId().equals(companyId)) {
            throw new RuntimeException("Access Denied");
        }

        if (!"ACCEPTED".equals(chatRequest.getStatus())) {
            throw new RuntimeException("Chat not accepted yet");
        }

        List<ChatMessage> messages =
                chatMessageRepository.findByChatRequestIdOrderBySentAtAsc(chatRequestId);

        model.addAttribute("chatRequest", chatRequest);
        model.addAttribute("messages", messages);

        return "Company_Chat"; // JSP page
    }




}
