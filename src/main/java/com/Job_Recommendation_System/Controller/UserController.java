package com.Job_Recommendation_System.Controller;
import javax.servlet.http.HttpServletRequest;

import com.Job_Recommendation_System.Model.*;
import com.Job_Recommendation_System.Repository.*;
import com.Job_Recommendation_System.Service.UserDashboardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.nio.channels.SelectionKey;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;

@Controller
public class UserController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private EducationRepository educationRepository;

    @Autowired
    private ExperienceRepository experienceRepository;

    @Autowired
    private SkillRepository skillRepository;

    @Autowired
    private UploadJobRepository uploadJobRepository;

    @Autowired
    private AppliedJobRepository appliedJobRepository;

    @Autowired
    private UserDashboardService userDashboardService;

    @Autowired
    private ProjectRepository projectRepository;

    @GetMapping("/UserHome")
    public String userHome(HttpSession session, Model model) {
        Long userId = (Long) session.getAttribute("User_id");

        if (userId == null) {
            return "redirect:/User_Login";
        }

        // Get user details
        User user = userRepository.findById(userId).orElse(null);
        if (user == null) {
            return "redirect:/User_Login";
        }

        // 1. Get User Statistics
        Map<String, Object> statistics = userDashboardService.getUserStatistics(userId);
        model.addAllAttributes(statistics);

        // 2. Get Recommended Jobs (top 6)
        List<RecommendedJobDTO> recommendedJobs = userDashboardService.getRecommendedJobs(userId, 6);
        model.addAttribute("recommendedJobs", recommendedJobs);

        // 3. Get Top Companies (top 6)
        List<CompanyDTO> topCompanies = userDashboardService.getTopCompanies(6);
        model.addAttribute("topCompanies", topCompanies);

        // 4. Get Recent Applications (last 5)
        List<ApplicationStatusDTO> recentApplications = userDashboardService.getRecentApplications(userId, 5);
        model.addAttribute("recentApplications", recentApplications);

        // 5. User info
        model.addAttribute("user", user);
        model.addAttribute("userName", user.getFullname());

        return "User_Home";
    }


    @GetMapping("/UpdateProfile")
    public String editProfile(HttpSession session, Model model) {
        Long userId = (Long) session.getAttribute("User_id");

        User user = userRepository.findById(userId).orElseThrow();

        // Assuming User has lists
        List<Education> educations = educationRepository.findByUserId(userId);
        List<Experience> experiences = experienceRepository.findByUserId(userId);
        List<Skills> skills = skillRepository.findByUserId(userId);

        model.addAttribute("user", user);
        model.addAttribute("educations", educations);
        model.addAttribute("experiences", experiences);
        model.addAttribute("skills", skills);
        model.addAttribute("projects",    projectRepository.findByUserId(userId));

        return "Update_Profile";
    }


    @PostMapping("/updatePersonalDetails")
    public String updatePersonalDetails(
            @RequestParam String fullName,
            @RequestParam String email,
            @RequestParam String mobile,
            @RequestParam String location,
            @RequestParam(required = false) Double desiredSalary,
            @RequestParam("profileImage") MultipartFile profileImage,
            @RequestParam("resume") MultipartFile resume,
            HttpSession session , Model model
    ) throws IOException {

        Long userId = (Long) session.getAttribute("User_id");  // 🔹 Long

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        user.setFullname(fullName);
        user.setEmail(email);
        user.setMobile(mobile);
        user.setAddress(location);
        user.setDesiredSalary(desiredSalary);

        if (!profileImage.isEmpty()) {
            user.setProfileImage(profileImage.getBytes());
        }

        if (!resume.isEmpty()) {
            user.setResume(resume.getBytes());
            user.setResumeFileName(resume.getOriginalFilename());
            user.setResumeContentType(resume.getContentType());

            user.setResumeUpdatedAt(LocalDateTime.now());
        }

        userRepository.save(user);

        // Assuming User has lists
        List<Education> educations = educationRepository.findByUserId(userId);
        List<Experience> experiences = experienceRepository.findByUserId(userId);
        List<Skills> skills = skillRepository.findByUserId(userId);

        model.addAttribute("user", user);
        model.addAttribute("educations", educations);
        model.addAttribute("experiences", experiences);
        model.addAttribute("skills", skills);
        model.addAttribute("projects",    projectRepository.findByUserId(userId));
        return "Update_Profile";
    }


    @PostMapping("/updateEducation")
    public String updateProfile(
            @RequestParam("degree[]") List<String> degrees,
            @RequestParam("college[]") List<String> colleges,
            @RequestParam("year[]") List<String> years,
            @RequestParam("percentage[]") List<String> percentages,
            @RequestParam("specialization[]") List<String> specializations,
            HttpSession session, Model model
    ) {

        Long userId = (Long) session.getAttribute("User_id");

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        // Existing education records
        List<Education> existingEducations = educationRepository.findByUserId(userId);

        for (int i = 0; i < degrees.size(); i++) {

            String degree = degrees.get(i).trim().toLowerCase();

            boolean degreeAlreadyExists = false;

            // 🔍 Check against DB + current submission
            for (Education existing : existingEducations) {
                String exDegree = existing.getDegree().trim().toLowerCase();

                // ❌ SAME DEGREE → REJECT
                if (exDegree.equals(degree)) {
                    degreeAlreadyExists = true;
                    break;
                }
            }

            if (!degreeAlreadyExists) {
                Education edu = new Education();
                edu.setUser(user);
                edu.setDegree(degrees.get(i));
                edu.setInstitute(colleges.get(i));
                edu.setYearOfPassing(years.get(i));
                edu.setPercentage(percentages.get(i));
                edu.setSpecialization(specializations.get(i));

                educationRepository.save(edu);
                existingEducations.add(edu); // prevents duplicates in same submission
            }
        }

        model.addAttribute("user", user);
        model.addAttribute("educations", educationRepository.findByUserId(userId));
        model.addAttribute("experiences", experienceRepository.findByUserId(userId));
        model.addAttribute("skills", skillRepository.findByUserId(userId));
        model.addAttribute("projects",    projectRepository.findByUserId(userId));
        return "Update_Profile";
    }


    @PostMapping("/updateExperience")
    public String updateExperience(
            @RequestParam("companyName[]") List<String> companyNames,
            @RequestParam("role[]") List<String> roles,
            @RequestParam("startDate[]") List<String> startDates,
            @RequestParam("endDate[]") List<String> endDates,
            @RequestParam("description[]") List<String> descriptions,
            HttpSession session, Model model
    ) {
        Long userId = (Long) session.getAttribute("User_id");

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        // Load existing experiences for this user
        List<Experience> existingExperiences = experienceRepository.findByUserId(userId);

        for (int i = 0; i < companyNames.size(); i++) {
            String company = companyNames.get(i).trim();
            String role = roles.get(i).trim();
            LocalDate start = LocalDate.parse(startDates.get(i).trim());
            LocalDate end = LocalDate.parse(endDates.get(i).trim());

            boolean duplicateFound = false;
            boolean overlapFound = false;

            for (Experience existing : existingExperiences) {
                LocalDate existingStart = LocalDate.parse(existing.getStartDate());
                LocalDate existingEnd = LocalDate.parse(existing.getEndDate());

                // 1️⃣ Exact duplicate
                if (existing.getCompanyName().equalsIgnoreCase(company) &&
                        existing.getRole().equalsIgnoreCase(role) &&
                        existingStart.equals(start) &&
                        existingEnd.equals(end)) {
                    duplicateFound = true;
                    break;
                }

                // 2️⃣ Overlap with any experience period
                boolean isOverlap = !end.isBefore(existingStart) && !start.isAfter(existingEnd);
                if (isOverlap) {
                    overlapFound = true;
                    break;
                }
            }

            if (!duplicateFound && !overlapFound) {
                Experience exp = new Experience();
                exp.setUser(user);
                exp.setCompanyName(company);
                exp.setRole(role);
                exp.setStartDate(startDates.get(i).trim());
                exp.setEndDate(endDates.get(i).trim());
                exp.setDescription(descriptions.get(i).trim());

                experienceRepository.save(exp);
                existingExperiences.add(exp); // include for checking next entries
            }
        }


        // Reload updated lists for view
        List<Education> educations = educationRepository.findByUserId(userId);
        List<Experience> experiences = experienceRepository.findByUserId(userId);
        List<Skills> skills = skillRepository.findByUserId(userId);

        model.addAttribute("user", user);
        model.addAttribute("educations", educations);
        model.addAttribute("experiences", experiences);
        model.addAttribute("skills", skills);
        model.addAttribute("projects",    projectRepository.findByUserId(userId));
        return "Update_Profile";
    }


    @PostMapping("/updateSkills")
    public String updateSkills(
            @RequestParam("skillName[]") List<String> skillNames,
            @RequestParam("skillExp[]") List<Double> skillExps,
            HttpSession session, Model model
    ) {
        Long userId = (Long) session.getAttribute("User_id");
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        // Get all existing skills for the user and normalize to lowercase
        List<Skills> existingSkills = skillRepository.findByUserId(userId);
        Set<String> existingSkillNames = existingSkills.stream()
                .map(s -> s.getSkillsName().trim().toLowerCase())
                .collect(Collectors.toSet());

        // Track skills added in this submission to avoid duplicates in same form
        Set<String> submissionSkills = new HashSet<>();

        for (int i = 0; i < skillNames.size(); i++) {
            String skillName = skillNames.get(i).trim();
            String normalizedSkill = skillName.toLowerCase();
            Double skillExp = skillExps.get(i);

            // Only add skill if it doesn't already exist in DB and not in this submission
            if (!existingSkillNames.contains(normalizedSkill) && !submissionSkills.contains(normalizedSkill)) {
                Skills skill = new Skills();
                skill.setUser(user);
                skill.setSkillsName(skillName);  // Save original casing
                skill.setSkillExperience(skillExp);

                skillRepository.save(skill);
                submissionSkills.add(normalizedSkill); // Prevent duplicates in same submission
            }
        }

        // Reload updated lists for view
        List<Education> educations = educationRepository.findByUserId(userId);
        List<Experience> experiences = experienceRepository.findByUserId(userId);
        List<Skills> skills = skillRepository.findByUserId(userId);

        model.addAttribute("user", user);
        model.addAttribute("educations", educations);
        model.addAttribute("experiences", experiences);
        model.addAttribute("skills", skills);
        model.addAttribute("projects",    projectRepository.findByUserId(userId));
        return "Update_Profile";
    }


    @PostMapping("/applyJob")
    public String applyJob(
            @RequestParam Long jobId,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {
        Long userId = (Long) session.getAttribute("User_id");

        if (userId == null) {
            return "redirect:/login";
        }

        // 🔹 Prevent duplicate apply
        if (appliedJobRepository.existsByUserIdAndJobId(userId, jobId)) {
            redirectAttributes.addFlashAttribute("error",
                    "You have already applied for this job");
            return "redirect:/jobDetails?jobId=" + jobId;
        }

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        Upload_Job job = uploadJobRepository.findById(jobId)
                .orElseThrow(() -> new RuntimeException("Job not found"));

        AppliedJob appliedJob = new AppliedJob();

        // 🔹 Relations
        appliedJob.setUser(user);
        appliedJob.setJob(job);
        appliedJob.setJobTitle(job.getRole());
        appliedJob.setApplicationStatus("APPLIED");


        // 🔹 USER SNAPSHOT
        appliedJob.setUserName(user.getFullname());
        appliedJob.setUserEmail(user.getEmail());
        appliedJob.setUserMobile(user.getMobile());
        appliedJob.setDesiredSalary(user.getDesiredSalary());

        // 🔹 COMPANY SNAPSHOT
        appliedJob.setCompanyName(job.getCompany());
        appliedJob.setCompanyEmail(job.getEmail());

        // 🔹 RESUME SNAPSHOT
        appliedJob.setResume(user.getResume());
        appliedJob.setResumeFileName(user.getResumeFileName());
        appliedJob.setResumeContentType(user.getResumeContentType());

        // 🔹 DATE
        appliedJob.setAppliedDate(new Date());

        appliedJobRepository.save(appliedJob);

        redirectAttributes.addFlashAttribute("success",
                "Job applied successfully!");

        return "redirect:/jobDetails?jobId=" + jobId;
    }

    @GetMapping("/ApplicationStatus")
    public String myAppliedJobs(HttpSession session, Model model) {

        Long userId = (Long) session.getAttribute("User_id");

        if (userId == null) {
            return "redirect:/login";
        }

        List<AppliedJob> appliedJobs =
                appliedJobRepository.findByUserIdOrderByAppliedDateDesc(userId);

        model.addAttribute("appliedJobs", appliedJobs);

        return "Application_Status";
    }



    @ResponseBody
    @DeleteMapping("/deleteEducation/{id}")
    public ResponseEntity<Map<String, Object>> deleteEducation(
            @PathVariable Integer id,
            HttpSession session) {

        Map<String, Object> response = new HashMap<>();
        Long userId = (Long) session.getAttribute("User_id");

        if (userId == null) {
            response.put("success", false);
            response.put("message", "Session expired. Please login again.");
            return ResponseEntity.status(401).body(response);
        }

        try {
            Education education = educationRepository.findById(id)
                    .orElseThrow(() -> new RuntimeException("Education not found"));

            // Security check: only delete if belongs to logged-in user
            if (!education.getUser().getId().equals(userId)) {
                response.put("success", false);
                response.put("message", "Unauthorized action.");
                return ResponseEntity.status(403).body(response);
            }

            educationRepository.deleteById(id);
            response.put("success", true);
            response.put("message", "Education deleted successfully.");
            return ResponseEntity.ok(response);

        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Error: " + e.getMessage());
            return ResponseEntity.status(500).body(response);
        }
    }

    @ResponseBody
    @DeleteMapping("/deleteExperience/{id}")
    public ResponseEntity<Map<String, Object>> deleteExperience(
            @PathVariable Integer id,
            HttpSession session) {

        Map<String, Object> response = new HashMap<>();
        Long userId = (Long) session.getAttribute("User_id");

        if (userId == null) {
            response.put("success", false);
            response.put("message", "Session expired. Please login again.");
            return ResponseEntity.status(401).body(response);
        }

        try {
            Experience experience = experienceRepository.findById(id)
                    .orElseThrow(() -> new RuntimeException("Experience not found"));

            if (!experience.getUser().getId().equals(userId)) {
                response.put("success", false);
                response.put("message", "Unauthorized action.");
                return ResponseEntity.status(403).body(response);
            }

            experienceRepository.deleteById(id);
            response.put("success", true);
            response.put("message", "Experience deleted successfully.");
            return ResponseEntity.ok(response);

        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Error: " + e.getMessage());
            return ResponseEntity.status(500).body(response);
        }
    }

    @ResponseBody
    @DeleteMapping("/deleteSkill/{id}")
    public ResponseEntity<Map<String, Object>> deleteSkill(
            @PathVariable Integer id,
            HttpSession session) {

        Map<String, Object> response = new HashMap<>();
        Long userId = (Long) session.getAttribute("User_id");

        if (userId == null) {
            response.put("success", false);
            response.put("message", "Session expired. Please login again.");
            return ResponseEntity.status(401).body(response);
        }

        try {
            Skills skill = skillRepository.findById(id)
                    .orElseThrow(() -> new RuntimeException("Skill not found"));

            if (!skill.getUser().getId().equals(userId)) {
                response.put("success", false);
                response.put("message", "Unauthorized action.");
                return ResponseEntity.status(403).body(response);
            }

            skillRepository.deleteById(id);
            response.put("success", true);
            response.put("message", "Skill deleted successfully.");
            return ResponseEntity.ok(response);

        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Error: " + e.getMessage());
            return ResponseEntity.status(500).body(response);
        }
    }

// ─────────────────────────────────────────────
// PROJECT CRUD ENDPOINTS
// ─────────────────────────────────────────────



    @PostMapping("/addProject")
    public String addProject(
            HttpServletRequest request,
            HttpSession session,
            Model model) {

        Long userId = (Long) session.getAttribute("User_id");
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        // ── Read raw parameter arrays from request (NO comma-splitting) ──
        String[] projectTitles       = emptyIfNull(request.getParameterValues("projectTitle[]"));
        String[] projectDescriptions = emptyIfNull(request.getParameterValues("projectDescription[]"));
        String[] techStacks          = emptyIfNull(request.getParameterValues("techStack[]")); // ✅ full string
        String[] projectLinks        = emptyIfNull(request.getParameterValues("projectLink[]"));
        String[] githubLinks         = emptyIfNull(request.getParameterValues("githubLink[]"));
        String[] startDates          = emptyIfNull(request.getParameterValues("startDate[]"));
        String[] endDates            = emptyIfNull(request.getParameterValues("endDate[]"));
        String[] projectStatuses     = emptyIfNull(request.getParameterValues("projectStatus[]"));

        // Guard: nothing to save
        if (projectTitles.length == 0) {
            model.addAttribute("user", user);
            model.addAttribute("educations",  educationRepository.findByUserId(userId));
            model.addAttribute("experiences", experienceRepository.findByUserId(userId));
            model.addAttribute("skills",      skillRepository.findByUserId(userId));
            model.addAttribute("projects",    projectRepository.findByUserId(userId));
            return "Update_Profile";
        }

        // ── Existing project titles (to prevent duplicates) ──
        List<Project> existingProjects = projectRepository.findByUserId(userId);
        Set<String> existingTitles = new HashSet<>();
        for (Project p : existingProjects) {
            existingTitles.add(p.getProjectTitle().trim().toLowerCase());
        }

        // ── Save each project ──
        for (int i = 0; i < projectTitles.length; i++) {
            String title = projectTitles[i].trim();

            if (title.isEmpty() || existingTitles.contains(title.toLowerCase())) {
                continue; // skip blank or duplicate
            }

            // ✅ techStacks[i] = "Java, Spring Boot, MySQL, HTML, CSS" (full string)
            String techStack = (i < techStacks.length) ? techStacks[i].trim() : "";

            Project project = new Project();
            project.setUser(user);
            project.setProjectTitle(title);
            project.setProjectDescription((i < projectDescriptions.length) ? projectDescriptions[i].trim() : "");
            project.setTechStack(techStack);
            project.setProjectLink((i < projectLinks.length)  ? projectLinks[i].trim()  : "");
            project.setGithubLink((i < githubLinks.length)    ? githubLinks[i].trim()   : "");
            project.setStartDate((i < startDates.length)      ? startDates[i].trim()    : "");
            project.setEndDate((i < endDates.length)          ? endDates[i].trim()      : "");
            project.setProjectStatus((i < projectStatuses.length) ? projectStatuses[i].trim() : "");

            projectRepository.save(project);
            existingTitles.add(title.toLowerCase()); // prevent duplicates within same submit
        }

        model.addAttribute("user",        user);
        model.addAttribute("educations",  educationRepository.findByUserId(userId));
        model.addAttribute("experiences", experienceRepository.findByUserId(userId));
        model.addAttribute("skills",      skillRepository.findByUserId(userId));
        model.addAttribute("projects",    projectRepository.findByUserId(userId));

        return "Update_Profile";
    }

    // ── Helper: return empty array instead of null ──
    private String[] emptyIfNull(String[] arr) {
        return arr != null ? arr : new String[0];
    }

    @ResponseBody
    @DeleteMapping("/deleteProject/{id}")
    public ResponseEntity<Map<String, Object>> deleteProject(
            @PathVariable Long id,
            HttpSession session) {

        Map<String, Object> response = new HashMap<>();
        Long userId = (Long) session.getAttribute("User_id");

        if (userId == null) {
            response.put("success", false);
            response.put("message", "Session expired. Please login again.");
            return ResponseEntity.status(401).body(response);
        }

        try {
            Project project = projectRepository.findById(id)
                    .orElseThrow(() -> new RuntimeException("Project not found"));

            if (!project.getUser().getId().equals(userId)) {
                response.put("success", false);
                response.put("message", "Unauthorized action.");
                return ResponseEntity.status(403).body(response);
            }

            projectRepository.deleteById(id);
            response.put("success", true);
            response.put("message", "Project deleted successfully.");
            return ResponseEntity.ok(response);

        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Error: " + e.getMessage());
            return ResponseEntity.status(500).body(response);
        }
    }

    @GetMapping("/viewResume/{id}")
    @ResponseBody
    public ResponseEntity<byte[]> viewResume(@PathVariable Long id) {

        User user = userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("User not found"));

        byte[] resumeBytes = user.getResume();

        // Check if resume exists
        if (resumeBytes == null || resumeBytes.length == 0) {
            return ResponseEntity
                    .notFound()
                    .build();
        }

        // Determine content type (default to PDF)
        String contentType = user.getResumeContentType();
        if (contentType == null || contentType.isEmpty()) {
            contentType = "application/pdf";
        }

        HttpHeaders headers = new HttpHeaders();

        // "inline" → opens in browser tab (PDF viewer)
        headers.add(HttpHeaders.CONTENT_DISPOSITION,
                "inline; filename=\"" + sanitizeFileName(user.getResumeFileName()) + "\"");

        headers.setContentType(MediaType.parseMediaType(contentType));
        headers.setContentLength(resumeBytes.length);

        return ResponseEntity.ok()
                .headers(headers)
                .body(resumeBytes);
    }

    // ─────────────────────────────────────────────
// DOWNLOAD RESUME — Forces file download
// ─────────────────────────────────────────────
    @GetMapping("/downloadResume/{id}")
    @ResponseBody
    public ResponseEntity<byte[]> downloadResume(@PathVariable Long id) {

        User user = userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("User not found"));

        byte[] resumeBytes = user.getResume();

        if (resumeBytes == null || resumeBytes.length == 0) {
            return ResponseEntity
                    .notFound()
                    .build();
        }

        String contentType = user.getResumeContentType();
        if (contentType == null || contentType.isEmpty()) {
            contentType = "application/pdf";
        }

        String fileName = sanitizeFileName(user.getResumeFileName());

        HttpHeaders headers = new HttpHeaders();

        // "attachment" → forces download dialog
        headers.add(HttpHeaders.CONTENT_DISPOSITION,
                "attachment; filename=\"" + fileName + "\"");

        headers.setContentType(MediaType.parseMediaType(contentType));
        headers.setContentLength(resumeBytes.length);

        return ResponseEntity.ok()
                .headers(headers)
                .body(resumeBytes);
    }

    // ─────────────────────────────────────────────
// HELPER — Sanitize file name
// ─────────────────────────────────────────────
    private String sanitizeFileName(String fileName) {
        if (fileName == null || fileName.isEmpty()) {
            return "resume.pdf";
        }
        // Remove unsafe characters
        return fileName.replaceAll("[^a-zA-Z0-9._\\-]", "_");
    }



    // ─────────────────────────────────────────────
// DOWNLOAD JD — Forces file download
// ─────────────────────────────────────────────
    @GetMapping("/downloadJD/{id}")
    @ResponseBody
    public ResponseEntity<byte[]> downloadjd(@PathVariable Long id) {

        Upload_Job job = uploadJobRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Job not found"));

        byte[] jdBytes = job.getAttachment();

        if (jdBytes == null || jdBytes.length == 0) {
            return ResponseEntity
                    .notFound()
                    .build();
        }

        String contentType = job.getFileType();
        if (contentType == null || contentType.isEmpty()) {
            contentType = "application/pdf";
        }

        String fileName = sanitizeFileName(job.getFileName());

        HttpHeaders headers = new HttpHeaders();

        // "attachment" → forces download dialog
        headers.add(HttpHeaders.CONTENT_DISPOSITION,
                "attachment; filename=\"" + fileName + "\"");

        headers.setContentType(MediaType.parseMediaType(contentType));
        headers.setContentLength(jdBytes.length);

        return ResponseEntity.ok()
                .headers(headers)
                .body(jdBytes);
    }

    // ─────────────────────────────────────────────
// HELPER — Sanitize file name
// ─────────────────────────────────────────────
    private String sanitizeFileNam(String fileName) {
        if (fileName == null || fileName.isEmpty()) {
            return "resume.pdf";
        }
        // Remove unsafe characters
        return fileName.replaceAll("[^a-zA-Z0-9._\\-]", "_");
    }


}
