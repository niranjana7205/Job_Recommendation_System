package com.Job_Recommendation_System.Repository;

import com.Job_Recommendation_System.Model.Education;
import com.Job_Recommendation_System.Model.Skills;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface EducationRepository extends JpaRepository<Education, Integer> {
    List<Education> findByUserId(Long userId);
}
