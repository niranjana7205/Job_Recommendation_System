package com.Job_Recommendation_System.Repository;


import com.Job_Recommendation_System.Model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
@Repository

public interface UserRepository extends JpaRepository<User, Long> {
    User findByEmail(String email);

    boolean existsByEmail(String email);
    List<User> findByStatus(String status);


    long countByCreatedDateBetween(LocalDateTime startDate, LocalDateTime endDate);
    long countByStatus(String status);

    // Custom queries
    @Query(value = "SELECT fullname, created_date FROM user_register ORDER BY created_date DESC LIMIT 2",
            nativeQuery = true)
    List<Object[]> findRecentRegistrations();

}
