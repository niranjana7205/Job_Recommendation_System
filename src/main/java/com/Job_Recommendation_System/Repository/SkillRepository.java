package com.Job_Recommendation_System.Repository;

import com.Job_Recommendation_System.Model.Skills;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository

public interface SkillRepository extends JpaRepository<Skills,Integer> {
    List<Skills> findByUserId(Long userId);
}
