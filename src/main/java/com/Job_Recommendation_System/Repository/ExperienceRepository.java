package com.Job_Recommendation_System.Repository;

import com.Job_Recommendation_System.Model.Education;
import com.Job_Recommendation_System.Model.Experience;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository

public interface ExperienceRepository extends JpaRepository<Experience, Integer> {
    List<Experience> findByUserId(Long userId);
}
