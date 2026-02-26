package com.Job_Recommendation_System.Controller;

import com.Job_Recommendation_System.Model.AppliedJob;
import com.Job_Recommendation_System.Model.Company;
import com.Job_Recommendation_System.Model.Upload_Job;
import com.Job_Recommendation_System.Repository.AppliedJobRepository;
import com.Job_Recommendation_System.Repository.CompanyRepository;
import com.Job_Recommendation_System.Repository.UploadJobRepository;
import com.Job_Recommendation_System.Service.CompanyDashboardService;
import com.Job_Recommendation_System.Service.EmailService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@Controller
public class CompanyController {

    @Autowired
    private CompanyRepository companyRepository;

    @Autowired
    private UploadJobRepository uploadJobRepository;

    @Autowired
    private AppliedJobRepository appliedJobRepository;


    @Autowired
    private CompanyDashboardService companyDashboardService;

    @GetMapping("/CompanyHome")
    public String companyHome(HttpSession session, Model model) {

        String companyEmail = (String) session.getAttribute("Company_email");
        // OR however you store the company in session, e.g.:
        // Company company = (Company) session.getAttribute("company");
        // String companyEmail = company.getCompanyEmail();

        if (companyEmail == null) {
            return "redirect:/Company_Login";
        }

        Company company = companyRepository.findByCompanyEmail(companyEmail);
        model.addAttribute("company", company);

        // ── Stats ──
        Map<String, Object> stats = companyDashboardService.getCompanyStats(companyEmail);
        model.addAllAttributes(stats);

        // ── Recent Applicants ──
        model.addAttribute("recentApplicants",
                companyDashboardService.getRecentApplicants(companyEmail));

        // ── Chart Data ──
        Map<String, Object> chartData = companyDashboardService.getChartData(companyEmail);
        model.addAttribute("chartLabels", chartData.get("labels"));
        model.addAttribute("chartData",   chartData.get("data"));

        // ── Activity Feed ──
        model.addAttribute("recentActivity",
                companyDashboardService.getRecentActivity(companyEmail));

        // ── Posted Jobs ──
        model.addAttribute("postedJobs",
                companyDashboardService.getPostedJobsSummary(companyEmail));

        return "Company_Home";
    }

    @GetMapping("/UploadJob")
    public String uploadJob(Model model,HttpSession session){
        String email = (String) session.getAttribute("Company_email");

        if (email == null) {
            return "redirect:/Company_Login"; // redirect if not logged in
        }
        Company company = companyRepository.findByCompanyEmail(email);
        model.addAttribute("company", company);
        return "Upload_Job";
    }

    @PostMapping("/upload_job")
    public String UploadJob(Model model, HttpSession session, HttpServletRequest request,
                              @RequestParam("type") String type,
                              @RequestParam("CompanyEmail") String Email,
                              @RequestParam("company") String company,
                              @RequestParam("role") String role,
                              @RequestParam("location") String location,
                              @RequestParam("workType") String workType,
                              @RequestParam("experience") String experience,
                              @RequestParam("salary") String salary,
                              @RequestParam("duration") String duration,
                              @RequestParam("lastDate") String lastDate,
                              @RequestParam("description") String description,
                              @RequestParam("responsibilities") String responsibilities,
                              @RequestParam("skillsRequired") String skillsRequired,
                              @RequestParam("applyLink") String applyLink,
                              @RequestParam("contactEmail") String contactEmail,
                              @RequestParam(value = "notes", required = false) String notes,
                              @RequestParam(value = "attachment", required = false) MultipartFile attachment
    ) throws IOException {

        Upload_Job job = new Upload_Job();
        job.setType(type);
        job.setEmail(Email);
        job.setCompany(company);
        job.setRole(role);
        job.setLocation(location);
        job.setWorkType(workType);
        job.setExperience(experience);
        job.setSalary(salary);
        job.setDuration(duration);
        job.setLastDate(lastDate);
        job.setDescription(description);
        job.setResponsibilities(responsibilities);
        job.setSkillsRequired(skillsRequired);
        job.setApplyLink(applyLink);
        job.setContactEmail(contactEmail);
        job.setNotes(notes);
        job.setCreatedDate(LocalDateTime.now());

        if (attachment != null && !attachment.isEmpty()) {
            job.setAttachment(attachment.getBytes());
            job.setFileName(attachment.getOriginalFilename());
            job.setFileType(attachment.getContentType());
        }

        uploadJobRepository.save(job);

        String email = (String) session.getAttribute("Company_email");

        Company companys = companyRepository.findByCompanyEmail(email);
        request.setAttribute("msg", "Job Uploaded Successfully!!");
        model.addAttribute("alumni", companys);
        model.addAttribute("bodyPage", "Upload_Job.jsp");
        model.addAttribute("currentPage", "Upload_Job");
        model.addAttribute("navPage", "Alumni_Nav.jsp");
        model.addAttribute("pageCss", "form.css");

        return "Upload_Job";
    }

    @GetMapping("/companyApplicants")
    public String companyApplicants(HttpSession session, Model model) {

        String companyEmail = (String) session.getAttribute("Company_email");

        if (companyEmail == null) {
            return "redirect:/companyLogin";
        }

        List<AppliedJob> applicants = appliedJobRepository
                .findByCompanyEmailOrderByAppliedDateDesc(companyEmail);

        model.addAttribute("applicants", applicants);

        return "Company_Applicants";
    }

    @GetMapping("/downloadResume")
    public ResponseEntity<byte[]> downloadResume(@RequestParam Long appliedJobId) {

        AppliedJob app = appliedJobRepository.findById(appliedJobId)
                .orElseThrow(() -> new RuntimeException("Application not found"));

        // Use the stored content type, not the filename
        String mimeType = app.getResumeContentType();  // application/pdf

        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + app.getResumeFileName() + "\"")
                .contentType(MediaType.parseMediaType(mimeType))
                .body(app.getResume());
    }

    @Autowired
    private EmailService emailService;

    @PostMapping("/updateApplicationStatus")
    public String updateApplicationStatus(
            @RequestParam Long appliedJobId,
            @RequestParam String status, Model model, HttpSession session
    ) {

        AppliedJob appliedJob = appliedJobRepository.findById(appliedJobId)
                .orElseThrow(() -> new RuntimeException("Application not found"));

        appliedJob.setApplicationStatus(status);
        appliedJobRepository.save(appliedJob);

        // ✅ Send email to user
        String userEmail = appliedJob.getUserEmail();
        String userName = appliedJob.getUserName();
        String jobRole = appliedJob.getJob().getRole();
        String companyName = appliedJob.getCompanyName();

        String subject = "Application Status Updated for " + jobRole;
        String body = "Hello " + userName + ",\n\n" +
                "Your application for the position of " + jobRole +
                " at " + companyName + " has been updated.\n" +
                "Current Status: " + status + "\n\n" +
                "Best Regards,\n" +
                companyName + " Recruitment Team";

        emailService.sendEmail(userEmail, subject, body);

        String companyEmail = (String) session.getAttribute("Company_email");

        if (companyEmail == null) {
            return "redirect:/companyLogin";
        }

        List<AppliedJob> applicants = appliedJobRepository
                .findByCompanyEmailOrderByAppliedDateDesc(companyEmail);

        model.addAttribute("applicants", applicants);

        return "Company_Applicants";
    }

    @GetMapping("/shortlistedApplicants")
    public String viewShortlistedApplicants(HttpSession session, Model model) {
        // Assuming company is logged in and email stored in session
        String companyEmail = (String) session.getAttribute("Company_email");

        if (companyEmail == null) {
            return "redirect:/companyLogin"; // redirect to login if not logged in
        }

        List<AppliedJob> shortlistedApplicants = appliedJobRepository
                .findByCompanyEmailAndApplicationStatus(companyEmail, "SHORTLISTED");

        model.addAttribute("applicants", shortlistedApplicants);

        return "Shortlisted_Applicants"; // your JSP page
    }


}
