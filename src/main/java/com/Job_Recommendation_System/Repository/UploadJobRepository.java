package com.Job_Recommendation_System.Repository;

import com.Job_Recommendation_System.Model.Upload_Job;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface UploadJobRepository extends JpaRepository<Upload_Job, Long> {

   
    List<Upload_Job> findAllByOrderByPostedDateDesc();

    List<Upload_Job> findByEmail(String email);

    long countByCreatedDateBetween(LocalDateTime startDate, LocalDateTime endDate);


}
