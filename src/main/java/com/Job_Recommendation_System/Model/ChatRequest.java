package com.Job_Recommendation_System.Model;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "chat_requests")
public class ChatRequest {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // 🔹 Who sent the request (USER / COMPANY)
    private String requestedBy; // USER or COMPANY

    // 🔹 Request status
    private String status; // PENDING, ACCEPTED, REJECTED

    // 🔹 User relation
    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    // 🔹 Company relation
    @ManyToOne
    @JoinColumn(name = "company_id")
    private Company company;

    // 🔹 Request timestamp
    @Temporal(TemporalType.TIMESTAMP)
    private Date requestedDate = new Date();

    // 🔹 Accepted timestamp
    @Temporal(TemporalType.TIMESTAMP)
    private Date acceptedDate;

    /* ================= GETTERS & SETTERS ================= */

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getRequestedBy() {
        return requestedBy;
    }

    public void setRequestedBy(String requestedBy) {
        this.requestedBy = requestedBy;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Company getCompany() {
        return company;
    }

    public void setCompany(Company company) {
        this.company = company;
    }

    public Date getRequestedDate() {
        return requestedDate;
    }

    public void setRequestedDate(Date requestedDate) {
        this.requestedDate = requestedDate;
    }

    public Date getAcceptedDate() {
        return acceptedDate;
    }

    public void setAcceptedDate(Date acceptedDate) {
        this.acceptedDate = acceptedDate;
    }
}
