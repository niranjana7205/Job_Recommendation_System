package com.Job_Recommendation_System.Repository;

import com.Job_Recommendation_System.Model.AppliedJob;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface AppliedJobRepository extends JpaRepository<AppliedJob, Long> {

    boolean existsByUserIdAndJobId(Long userId, Long jobId);

    List<AppliedJob> findByUserIdOrderByAppliedDateDesc(Long userId);

    List<AppliedJob> findByCompanyEmailOrderByAppliedDateDesc(String companyEmail);

    List<AppliedJob> findByCompanyEmailAndApplicationStatus(String companyEmail, String applicationStatus);

    List<AppliedJob> findByUserEmail(String userEmail);

    long countByApplicationStatus(String status);

    List<AppliedJob> findTop5ByOrderByAppliedDateDesc();
    long countByUserId(Long userId);

    // Count applications by user and status
    long countByUserIdAndApplicationStatus(Long userId, String status);

    // Get applications by status for a specific user
    List<AppliedJob> findByUserIdAndApplicationStatusOrderByAppliedDateDesc(Long userId, String status);
}


