package com.Job_Recommendation_System.Model;

public class ChatMessageDTO {

    private Long chatRequestId;


    private String senderType;


    private String senderName;

    public Long getSenderId() {
        return senderId;
    }

    public void setSenderId(Long senderId) {
        this.senderId = senderId;
    }

    private Long senderId;


    private String message;


    private String time;


    public Long getChatRequestId() {
        return chatRequestId;
    }

    public void setChatRequestId(Long chatRequestId) {
        this.chatRequestId = chatRequestId;
    }

    public String getSenderType() {
        return senderType;
    }

    public void setSenderType(String senderType) {
        this.senderType = senderType;
    }

    public String getSenderName() {
        return senderName;
    }

    public void setSenderName(String senderName) {
        this.senderName = senderName;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public String getTime() {
        return time;
    }

    public void setTime(String time) {
        this.time = time;
    }
}
