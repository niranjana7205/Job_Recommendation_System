package com.Job_Recommendation_System.Controller;

import com.Job_Recommendation_System.Model.Skills;
import com.Job_Recommendation_System.Model.Upload_Job;
import com.Job_Recommendation_System.Model.User;
import com.Job_Recommendation_System.Repository.SkillRepository;
import com.Job_Recommendation_System.Repository.UploadJobRepository;
import com.Job_Recommendation_System.Repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.autoconfigure.batch.BatchProperties;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.*;
import java.util.stream.Collectors;

@Controller
public class JobViewController {

    @Autowired
    private UploadJobRepository jobRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private SkillRepository skillRepository;


        @GetMapping("/viewJobs")
        public String viewAllJobs(
                @RequestParam(required = false) String keyword,
                @RequestParam(required = false) String location,
                @RequestParam(required = false) String experience,
                @RequestParam(required = false) String jobType,
                @RequestParam(required = false) String workType,
                @RequestParam(required = false) String experienceFilter,
                @RequestParam(required = false) String salary,
                @RequestParam(required = false) String sortBy,
                Model model) {

            // Get all jobs from database
            List<Upload_Job> jobs = jobRepository.findAllByOrderByPostedDateDesc();

            // Apply search filters
            jobs = applySearchFilters(jobs, keyword, location, experience);

            // Apply sidebar filters
            jobs = applyAdvancedFilters(jobs, jobType, workType, experienceFilter, salary);

            // Apply sorting
            jobs = applySorting(jobs, sortBy);

            model.addAttribute("jobs", jobs);

            return "View_Jobs";
        }

        /**
         * Apply search bar filters (keyword, location, experience)
         */
        private List<Upload_Job> applySearchFilters(List<Upload_Job> jobs, String keyword, String location, String experience) {

            // Filter by keyword (job role, company name, or description)
            if (keyword != null && !keyword.trim().isEmpty()) {
                String searchTerm = keyword.toLowerCase().trim();
                jobs = jobs.stream()
                        .filter(job ->
                                (job.getRole() != null && job.getRole().toLowerCase().contains(searchTerm)) ||
                                        (job.getCompany() != null && job.getCompany().toLowerCase().contains(searchTerm)) ||
                                        (job.getDescription() != null && job.getDescription().toLowerCase().contains(searchTerm)) ||
                                        (job.getSkillsRequired() != null && job.getSkillsRequired().toLowerCase().contains(searchTerm))
                        )
                        .collect(Collectors.toList());
            }

            // Filter by location
            if (location != null && !location.trim().isEmpty()) {
                String locationTerm = location.toLowerCase().trim();
                jobs = jobs.stream()
                        .filter(job -> job.getLocation() != null &&
                                job.getLocation().toLowerCase().contains(locationTerm))
                        .collect(Collectors.toList());
            }

            // Filter by experience
            if (experience != null && !experience.trim().isEmpty()) {
                try {
                    int expYears = Integer.parseInt(experience.trim());
                    jobs = jobs.stream()
                            .filter(job -> {
                                String jobExp = job.getExperience();
                                return jobExp != null && matchesExperience(jobExp, expYears);
                            })
                            .collect(Collectors.toList());
                } catch (NumberFormatException e) {
                    // If not a number, search as text
                    String expTerm = experience.toLowerCase().trim();
                    jobs = jobs.stream()
                            .filter(job -> job.getExperience() != null &&
                                    job.getExperience().toLowerCase().contains(expTerm))
                            .collect(Collectors.toList());
                }
            }

            return jobs;
        }

        /**
         * Apply advanced sidebar filters
         */
        private List<Upload_Job> applyAdvancedFilters(List<Upload_Job> jobs, String jobType,
                                                      String workType, String experienceFilter,
                                                      String salary) {

            // Filter by job type (Full Time, Part Time, Internship, Contract)
            if (jobType != null && !jobType.isEmpty()) {
                String[] types = jobType.split(",");
                jobs = jobs.stream()
                        .filter(job -> {
                            String jobJobType = job.getType();
                            if (jobJobType == null) return false;
                            for (String type : types) {
                                if (jobJobType.equalsIgnoreCase(type.trim())) {
                                    return true;
                                }
                            }
                            return false;
                        })
                        .collect(Collectors.toList());
            }

            // Filter by work type (Remote, On-site, Hybrid)
            if (workType != null && !workType.isEmpty()) {
                String[] types = workType.split(",");
                jobs = jobs.stream()
                        .filter(job -> {
                            String jobWorkType = job.getWorkType();
                            if (jobWorkType == null) return false;
                            for (String type : types) {
                                if (jobWorkType.toLowerCase().contains(type.toLowerCase().trim())) {
                                    return true;
                                }
                            }
                            return false;
                        })
                        .collect(Collectors.toList());
            }

            // Filter by experience range
            if (experienceFilter != null && !experienceFilter.isEmpty()) {
                String[] expRanges = experienceFilter.split(",");
                jobs = jobs.stream()
                        .filter(job -> {
                            String jobExp = job.getExperience();
                            if (jobExp == null) return false;
                            for (String range : expRanges) {
                                if (matchesExperienceRange(jobExp, range)) {
                                    return true;
                                }
                            }
                            return false;
                        })
                        .collect(Collectors.toList());
            }

            // Filter by salary
            if (salary != null && !salary.isEmpty()) {
                jobs = jobs.stream()
                        .filter(job -> job.getSalary() != null &&
                                matchesSalaryRange(job.getSalary(), salary))
                        .collect(Collectors.toList());
            }

            return jobs;
        }

        /**
         * Apply sorting to job list
         */
        private List<Upload_Job> applySorting(List<Upload_Job> jobs, String sortBy) {
            if (sortBy == null || sortBy.isEmpty() || sortBy.equals("recent")) {
                // Already sorted by posted date in repository
                return jobs;
            }

            switch (sortBy) {
                case "relevant":
                    // Keep default order for now
                    return jobs;

                case "salary-high":
                    return jobs.stream()
                            .sorted((j1, j2) -> compareSalary(j2.getSalary(), j1.getSalary()))
                            .collect(Collectors.toList());

                case "salary-low":
                    return jobs.stream()
                            .sorted((j1, j2) -> compareSalary(j1.getSalary(), j2.getSalary()))
                            .collect(Collectors.toList());

                default:
                    return jobs;
            }
        }

        /**
         * Helper method to check if job experience matches search experience
         */
        private boolean matchesExperience(String jobExp, int searchExp) {
            if (jobExp == null) return false;

            jobExp = jobExp.toLowerCase();

            // Handle "Fresher" or "0 years"
            if (searchExp == 0) {
                return jobExp.contains("fresher") || jobExp.contains("0") ||
                        jobExp.contains("no experience");
            }

            // Extract numbers from job experience string
            // Handle formats like "2-5 years", "3+ years", "5 years"
            String numericPart = jobExp.replaceAll("[^0-9-+]", "");

            try {
                if (numericPart.contains("-")) {
                    // Range format: "2-5"
                    String[] parts = numericPart.split("-");
                    int minExp = Integer.parseInt(parts[0]);
                    int maxExp = Integer.parseInt(parts[1]);
                    return searchExp >= minExp && searchExp <= maxExp;
                } else if (numericPart.contains("+")) {
                    // Plus format: "5+"
                    int minExp = Integer.parseInt(numericPart.replace("+", ""));
                    return searchExp >= minExp;
                } else if (!numericPart.isEmpty()) {
                    // Single number format: "3"
                    int exp = Integer.parseInt(numericPart);
                    return searchExp >= exp && searchExp <= exp + 2; // Allow 2 year range
                }
            } catch (NumberFormatException e) {
                // If parsing fails, do a contains check
                return jobExp.contains(String.valueOf(searchExp));
            }

            return false;
        }

        /**
         * Helper method to check if job matches experience range filter
         */
        private boolean matchesExperienceRange(String jobExp, String range) {
            if (jobExp == null) return false;

            jobExp = jobExp.toLowerCase();

            switch (range.trim()) {
                case "0":
                    return jobExp.contains("fresher") || jobExp.contains("0") ||
                            jobExp.contains("no experience");
                case "1-3":
                    return matchesRange(jobExp, 1, 3);
                case "3-5":
                    return matchesRange(jobExp, 3, 5);
                case "5-10":
                    return matchesRange(jobExp, 5, 10);
                case "10+":
                    return matchesRange(jobExp, 10, 100);
                default:
                    return false;
            }
        }

        /**
         * Helper method to check if job experience falls within a range
         */
        private boolean matchesRange(String jobExp, int minRange, int maxRange) {
            if (jobExp == null) return false;

            String numericPart = jobExp.replaceAll("[^0-9-+]", "");

            try {
                if (numericPart.contains("-")) {
                    // Range format: "2-5"
                    String[] parts = numericPart.split("-");
                    int minExp = Integer.parseInt(parts[0]);
                    int maxExp = Integer.parseInt(parts[1]);

                    // Check if there's any overlap between job experience and filter range
                    return !(maxExp < minRange || minExp > maxRange);
                } else if (numericPart.contains("+")) {
                    // Plus format: "5+"
                    int minExp = Integer.parseInt(numericPart.replace("+", ""));
                    return minExp <= maxRange;
                } else if (!numericPart.isEmpty()) {
                    // Single number format: "3"
                    int exp = Integer.parseInt(numericPart);
                    return exp >= minRange && exp <= maxRange;
                }
            } catch (NumberFormatException e) {
                return false;
            }

            return false;
        }

        /**
         * Helper method to check if salary matches salary range
         */
        private boolean matchesSalaryRange(String jobSalary, String range) {
            if (jobSalary == null) return false;

            try {
                // Extract numeric value from salary string
                // Handle formats like "5-8 LPA", "600000", "6 Lakhs", "₹500000"
                String cleanSalary = jobSalary.toLowerCase()
                        .replaceAll("[^0-9.-]", "");

                double salary;

                // Check if it's a range (e.g., "5-8")
                if (cleanSalary.contains("-")) {
                    String[] parts = cleanSalary.split("-");
                    // Take average of range
                    double min = Double.parseDouble(parts[0]);
                    double max = Double.parseDouble(parts[1]);
                    salary = (min + max) / 2;
                } else {
                    salary = Double.parseDouble(cleanSalary);
                }

                // Convert to lakhs if needed (assuming values > 100 are in actual rupees)
                if (salary > 100) {
                    salary = salary / 100000; // Convert to lakhs
                }

                switch (range.trim()) {
                    case "0-3":
                        return salary >= 0 && salary <= 3;
                    case "3-6":
                        return salary > 3 && salary <= 6;
                    case "6-10":
                        return salary > 6 && salary <= 10;
                    case "10-15":
                        return salary > 10 && salary <= 15;
                    case "15+":
                        return salary > 15;
                    default:
                        return false;
                }
            } catch (NumberFormatException e) {
                return false;
            }
        }

        /**
         * Helper method to compare salaries for sorting
         */
        private int compareSalary(String salary1, String salary2) {
            try {
                double sal1 = extractSalaryValue(salary1);
                double sal2 = extractSalaryValue(salary2);
                return Double.compare(sal1, sal2);
            } catch (Exception e) {
                return 0;
            }
        }

        /**
         * Extract numeric salary value for comparison
         */
        private double extractSalaryValue(String salary) {
            if (salary == null) return 0;

            String cleanSalary = salary.toLowerCase().replaceAll("[^0-9.-]", "");

            if (cleanSalary.contains("-")) {
                String[] parts = cleanSalary.split("-");
                double min = Double.parseDouble(parts[0]);
                double max = Double.parseDouble(parts[1]);
                return (min + max) / 2;
            } else {
                return Double.parseDouble(cleanSalary);
            }
        }


    @GetMapping("/jobDetails")
    public String jobDetails(
            @RequestParam Long jobId,
            HttpSession session,
            Model model
    ) {

        Upload_Job job = jobRepository.findById(jobId)
                .orElseThrow(() -> new RuntimeException("Job not found"));

        Long userId = (Long) session.getAttribute("User_id");
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        List<Skills> userSkills = skillRepository.findByUserId(userId);

        // Job skills
        String[] jobSkillsArray = job.getSkillsRequired().split(",");
        List<String> jobSkills = new ArrayList<>();
        for(String s: jobSkillsArray) jobSkills.add(s.trim());

        // User skill names
        Set<String> userSkillNames = userSkills.stream()
                .map(s -> s.getSkillsName().trim().toLowerCase())
                .collect(Collectors.toSet());

        // 1️⃣ Calculate matched skills
        int matchedSkills = 0;
        for (String js : jobSkills) {
            if (userSkillNames.contains(js.toLowerCase())) {
                matchedSkills++;
            }
        }
        double skillMatchPercent = ((double) matchedSkills / jobSkills.size()) * 100;

        // 2️⃣ Experience match
        double totalUserExp = userSkills.stream().mapToDouble(Skills::getSkillExperience).sum();
        double jobExp;
        try {
            jobExp = Double.parseDouble(job.getExperience());
        } catch (Exception e) {
            jobExp = 0;
        }
        double expMatchPercent = Math.min(totalUserExp / jobExp, 1.0) * 100;

        // 3️⃣ Total profile match
        double profileMatchPercent = (skillMatchPercent * 0.7) + (expMatchPercent * 0.3);

        // 4️⃣ Find missing skills
        List<String> missingSkills = jobSkills.stream()
                .filter(js -> !userSkillNames.contains(js.toLowerCase()))
                .collect(Collectors.toList());

        // 5️⃣ Recommend resources for missing skills
        Map<String, String> skillResources = new HashMap<>();
        skillResources.put("java", "https://www.geeksforgeeks.org/java/");
        skillResources.put("spring boot", "https://spring.io/guides/gs/spring-boot/");
        skillResources.put("mysql", "https://www.mysqltutorial.org/");
        skillResources.put("react", "https://reactjs.org/tutorial/tutorial.html");
        skillResources.put("python", "https://www.learnpython.org/");

        Map<String, String> missingSkillResources = new HashMap<>();
        for (String skill : missingSkills) {
            String key = skill.toLowerCase();
            if (skillResources.containsKey(key)) {
                missingSkillResources.put(skill, skillResources.get(key));
            } else {
                missingSkillResources.put(skill, "https://www.google.com/search?q=learn+" + skill.replace(" ", "+"));
            }
        }

        model.addAttribute("job", job);
        model.addAttribute("profileMatchPercent", Math.round(profileMatchPercent));
        model.addAttribute("missingSkillResources", missingSkillResources);

        return "Job_Details";
    }


}

