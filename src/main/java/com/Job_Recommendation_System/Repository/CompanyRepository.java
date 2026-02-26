package com.Job_Recommendation_System.Repository;

import com.Job_Recommendation_System.Model.Company;
import com.Job_Recommendation_System.Model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface CompanyRepository extends JpaRepository<Company, Long> {
    Company findByCompanyEmail(String companyEmail);

    boolean existsByCompanyEmail(String companyEmail);
    List<Company> findByStatus(String status);

    long countByCreatedDateBetween(LocalDateTime startDate, LocalDateTime endDate);
    long countByStatus(String status);

}
