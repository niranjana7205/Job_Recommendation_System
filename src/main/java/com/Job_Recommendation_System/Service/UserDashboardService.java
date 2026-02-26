package com.Job_Recommendation_System.Service;

import com.Job_Recommendation_System.Model.*;
import com.Job_Recommendation_System.Repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class UserDashboardService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private UploadJobRepository jobRepository;

    @Autowired
    private AppliedJobRepository appliedJobRepository;

    @Autowired
    private SkillRepository skillRepository;

    @Autowired
    private CompanyRepository companyRepository;

    /**
     * Get personalized statistics for user dashboard
     */
    public Map<String, Object> getUserStatistics(Long userId) {
        Map<String, Object> stats = new HashMap<>();

        User user = userRepository.findById(userId).orElse(null);
        if (user == null) {
            return stats;
        }

        // 1. Total Applications
        long totalApplications = appliedJobRepository.countByUserId(userId);
        stats.put("totalApplications", totalApplications);

        // 2. Applications by Status
        long pendingApplications = appliedJobRepository.countByUserIdAndApplicationStatus(userId, "APPLIED");
        long shortlistedApplications = appliedJobRepository.countByUserIdAndApplicationStatus(userId, "SHORTLISTED");
        long rejectedApplications = appliedJobRepository.countByUserIdAndApplicationStatus(userId, "REJECTED");
        long hiredApplications = appliedJobRepository.countByUserIdAndApplicationStatus(userId, "SELECTED");

        stats.put("pendingCount", pendingApplications);
        stats.put("shortlistedCount", shortlistedApplications);
        stats.put("rejectedCount", rejectedApplications);
        stats.put("selectedCount", hiredApplications);

        // 3. Available Jobs (total in platform)
        long availableJobs = jobRepository.count();
        stats.put("availableJobs", availableJobs);

        // 4. Jobs matching user profile
        List<Skills> userSkills = skillRepository.findByUserId(userId);
        long matchingJobs = getMatchingJobsCount(userSkills);
        stats.put("matchingJobs", matchingJobs);

        // 5. Total Companies
        long totalCompanies = companyRepository.count();
        stats.put("totalCompanies", totalCompanies);

        // 6. Profile Completion Percentage
        int profileCompletion = calculateProfileCompletion(user, userId);
        stats.put("profileCompletion", profileCompletion);

        return stats;
    }

    /**
     * Get recommended jobs based on user skills and preferences
     */
    public List<RecommendedJobDTO> getRecommendedJobs(Long userId, int limit) {
        User user = userRepository.findById(userId).orElse(null);
        if (user == null) {
            return new ArrayList<>();
        }

        // Get user's skills
        List<Skills> userSkills = skillRepository.findByUserId(userId);
        Set<String> skillNames = userSkills.stream()
                .map(s -> s.getSkillsName().toLowerCase())
                .collect(Collectors.toSet());

        // Get all jobs
        List<Upload_Job> allJobs = jobRepository.findAllByOrderByPostedDateDesc();

        // Get jobs user has already applied to
        List<AppliedJob> appliedJobs = appliedJobRepository.findByUserIdOrderByAppliedDateDesc(userId);
        Set<Long> appliedJobIds = appliedJobs.stream()
                .map(aj -> aj.getJob().getId())
                .collect(Collectors.toSet());

        // Score and filter jobs
        List<RecommendedJobDTO> recommendations = new ArrayList<>();

        for (Upload_Job job : allJobs) {
            // Skip if already applied
            if (appliedJobIds.contains(job.getId())) {
                continue;
            }

            int matchScore = calculateJobMatchScore(job, skillNames, user);

            if (matchScore > 0) {
                RecommendedJobDTO dto = new RecommendedJobDTO();
                dto.setJobId(job.getId());
                dto.setJobTitle(job.getRole());
                dto.setCompanyName(job.getCompany());
                dto.setLocation(job.getLocation());
                dto.setSalary(job.getSalary());
                dto.setWorkType(job.getWorkType());
                dto.setExperience(job.getExperience());
                dto.setPostedDate(job.getPostedDate());
                dto.setMatchScore(matchScore);
                dto.setSkillsRequired(job.getSkillsRequired());

                recommendations.add(dto);
            }
        }

        // Sort by match score (highest first)
        recommendations.sort((a, b) -> Integer.compare(b.getMatchScore(), a.getMatchScore()));

        // Return top N recommendations
        return recommendations.stream()
                .limit(limit)
                .collect(Collectors.toList());
    }

    /**
     * Get list of top companies hiring
     */
    public List<CompanyDTO> getTopCompanies(int limit) {
        List<Company> companies = companyRepository.findByStatus("APPROVED");

        // Count active jobs per company
        Map<String, Long> jobsPerCompany = new HashMap<>();
        List<Upload_Job> allJobs = jobRepository.findAll();

        for (Upload_Job job : allJobs) {
            String companyName = job.getCompany();
            jobsPerCompany.put(companyName, jobsPerCompany.getOrDefault(companyName, 0L) + 1);
        }

        List<CompanyDTO> companyList = new ArrayList<>();

        for (Company company : companies) {
            CompanyDTO dto = new CompanyDTO();
            dto.setCompanyName(company.getCompanyName());
            dto.setIndustryType(company.getIndustryType());
            dto.setLocation(company.getAddress());
            dto.setWebsite(company.getCompanyWebsite());
            dto.setActiveJobs(jobsPerCompany.getOrDefault(company.getCompanyName(), 0L));
            dto.setLogoBase64(company.getImageBase64());

            companyList.add(dto);
        }

        // Sort by active jobs count
        companyList.sort((a, b) -> Long.compare(b.getActiveJobs(), a.getActiveJobs()));

        return companyList.stream()
                .limit(limit)
                .collect(Collectors.toList());
    }

    /**
     * Get user's recent applications
     */
    public List<ApplicationStatusDTO> getRecentApplications(Long userId, int limit) {
        List<AppliedJob> appliedJobs = appliedJobRepository.findByUserIdOrderByAppliedDateDesc(userId);

        return appliedJobs.stream()
                .limit(limit)
                .map(aj -> {
                    ApplicationStatusDTO dto = new ApplicationStatusDTO();
                    dto.setJobTitle(aj.getJobTitle());
                    dto.setCompanyName(aj.getCompanyName());
                    dto.setApplicationStatus(aj.getApplicationStatus());
                    dto.setAppliedDate(aj.getAppliedDate());
                    dto.setJobId(aj.getJob().getId());
                    return dto;
                })
                .collect(Collectors.toList());
    }

    // ============ HELPER METHODS ============

    private int calculateJobMatchScore(Upload_Job job, Set<String> userSkills, User user) {
        int score = 0;

        // 1. Skill matching (max 50 points)
        if (job.getSkillsRequired() != null) {
            String[] jobSkills = job.getSkillsRequired().toLowerCase().split(",");
            int matchedSkills = 0;

            for (String jobSkill : jobSkills) {
                String trimmedSkill = jobSkill.trim();
                if (userSkills.contains(trimmedSkill)) {
                    matchedSkills++;
                }
            }

            if (jobSkills.length > 0) {
                score += (matchedSkills * 50) / jobSkills.length;
            }
        }

        // 2. Salary matching (max 30 points)
        if (user.getDesiredSalary() != null && job.getSalary() != null) {
            try {
                String salaryStr = job.getSalary().replaceAll("[^0-9.]", "");
                if (!salaryStr.isEmpty()) {
                    double jobSalary = Double.parseDouble(salaryStr);
                    if (jobSalary >= user.getDesiredSalary()) {
                        score += 30;
                    } else if (jobSalary >= user.getDesiredSalary() * 0.8) {
                        score += 20;
                    }
                }
            } catch (NumberFormatException e) {
                // Ignore salary parsing errors
            }
        }

        // 3. Location matching (max 20 points)
        if (user.getAddress() != null && job.getLocation() != null) {
            String userLocation = user.getAddress().toLowerCase();
            String jobLocation = job.getLocation().toLowerCase();

            if (userLocation.contains(jobLocation) || jobLocation.contains(userLocation)) {
                score += 20;
            }
        }

        return score;
    }

    private long getMatchingJobsCount(List<Skills> userSkills) {
        if (userSkills.isEmpty()) {
            return 0;
        }

        Set<String> skillNames = userSkills.stream()
                .map(s -> s.getSkillsName().toLowerCase())
                .collect(Collectors.toSet());

        List<Upload_Job> allJobs = jobRepository.findAll();
        long count = 0;

        for (Upload_Job job : allJobs) {
            if (job.getSkillsRequired() != null) {
                String[] jobSkills = job.getSkillsRequired().toLowerCase().split(",");
                for (String jobSkill : jobSkills) {
                    if (skillNames.contains(jobSkill.trim())) {
                        count++;
                        break;
                    }
                }
            }
        }

        return count;
    }

    private int calculateProfileCompletion(User user, Long userId) {
        int completion = 0;

        // Basic info (40%)
        if (user.getFullname() != null && !user.getFullname().isEmpty()) completion += 8;
        if (user.getEmail() != null && !user.getEmail().isEmpty()) completion += 8;
        if (user.getMobile() != null && !user.getMobile().isEmpty()) completion += 8;
        if (user.getAddress() != null && !user.getAddress().isEmpty()) completion += 8;
        if (user.getProfileImage() != null && user.getProfileImage().length > 0) completion += 8;

        // Resume (20%)
        if (user.getResume() != null && user.getResume().length > 0) completion += 20;

        // Education (15%)
        // Assuming there's an educationRepository
        // List<Education> educations = educationRepository.findByUserId(userId);
        // if (!educations.isEmpty()) completion += 15;
        completion += 15; // Placeholder

        // Experience (15%)
        // List<Experience> experiences = experienceRepository.findByUserId(userId);
        // if (!experiences.isEmpty()) completion += 15;
        completion += 15; // Placeholder

        // Skills (10%)
        List<Skills> skills = skillRepository.findByUserId(userId);
        if (!skills.isEmpty()) completion += 10;

        return completion;
    }
}

// ============ DTO CLASSES ============


