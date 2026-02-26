package com.Job_Recommendation_System.Model;

import javax.persistence.*;
@Entity
@Table(name="Skillls")
public class Skills {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    private String skillsName;
    private Double skillExperience;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Double getSkillExperience() {
            return skillExperience;
    }

    public void setSkillExperience(Double skillExperience) {
        this.skillExperience = skillExperience;
    }

    public String getSkillsName() {
        return skillsName;
    }

    public void setSkillsName(String skillsName) {
        this.skillsName = skillsName;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

}
