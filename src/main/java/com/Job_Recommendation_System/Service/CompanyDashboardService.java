// =====================================================================
// CompanyDashboardService.java
// Add to: src/main/java/com/Job_Recommendation_System/Service/
// =====================================================================
package com.Job_Recommendation_System.Service;

import com.Job_Recommendation_System.Model.AppliedJob;
import com.Job_Recommendation_System.Model.Upload_Job;
import com.Job_Recommendation_System.Repository.AppliedJobRepository;
import com.Job_Recommendation_System.Repository.UploadJobRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.text.SimpleDateFormat;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class CompanyDashboardService {

    @Autowired
    private UploadJobRepository jobRepository;

    @Autowired
    private AppliedJobRepository appliedJobRepository;

    // ─── Stats ───────────────────────────────────────────────────
    public Map<String, Object> getCompanyStats(String companyEmail) {
        Map<String, Object> stats = new HashMap<>();

        // Jobs posted by this company
        List<Upload_Job> jobs = jobRepository.findByEmail(companyEmail);
        stats.put("totalJobsPosted", jobs.size());

        // All applicants for this company
        List<AppliedJob> allApplicants =
                appliedJobRepository.findByCompanyEmailOrderByAppliedDateDesc(companyEmail);

        stats.put("totalApplicants", allApplicants.size());
        stats.put("pendingReview",
                allApplicants.stream()
                        .filter(a -> "APPLIED".equalsIgnoreCase(a.getApplicationStatus())
                                || "Pending".equalsIgnoreCase(a.getApplicationStatus()))
                        .count());
        stats.put("shortlistedCount",
                allApplicants.stream()
                        .filter(a -> "SHORTLISTED".equalsIgnoreCase(a.getApplicationStatus()))
                        .count());
        stats.put("hiredCount",
                allApplicants.stream()
                        .filter(a -> "SELECTED".equalsIgnoreCase(a.getApplicationStatus()))
                        .count());
        stats.put("rejectedCount",
                allApplicants.stream()
                        .filter(a -> "REJECTED".equalsIgnoreCase(a.getApplicationStatus()))
                        .count());

        return stats;
    }

    // ─── Recent applicants (last 8) ──────────────────────────────
    public List<AppliedJob> getRecentApplicants(String companyEmail) {
        return appliedJobRepository
                .findByCompanyEmailOrderByAppliedDateDesc(companyEmail)
                .stream().limit(8).collect(Collectors.toList());
    }

    // ─── Chart data: applications per day last 7 days ────────────
    public Map<String, Object> getChartData(String companyEmail) {
        List<AppliedJob> all =
                appliedJobRepository.findByCompanyEmailOrderByAppliedDateDesc(companyEmail);

        List<String> labels = new ArrayList<>();
        List<Long>   counts = new ArrayList<>();

        Calendar cal = Calendar.getInstance();
        SimpleDateFormat dayFmt = new SimpleDateFormat("EEE", Locale.ENGLISH);
        SimpleDateFormat dateFmt = new SimpleDateFormat("yyyy-MM-dd");

        for (int i = 6; i >= 0; i--) {
            Calendar dayCal = Calendar.getInstance();
            dayCal.add(Calendar.DAY_OF_YEAR, -i);
            String dayLabel = dayFmt.format(dayCal.getTime());
            String dateStr  = dateFmt.format(dayCal.getTime());

            long count = all.stream()
                    .filter(a -> a.getAppliedDate() != null &&
                            dateFmt.format(a.getAppliedDate()).equals(dateStr))
                    .count();

            labels.add("\"" + dayLabel + "\"");
            counts.add(count);
        }

        Map<String, Object> chart = new HashMap<>();
        chart.put("labels", "[" + String.join(",", labels) + "]");
        chart.put("data",   counts.toString());
        return chart;
    }

    // ─── Recent activity feed ─────────────────────────────────────
    public List<Map<String, String>> getRecentActivity(String companyEmail) {
        List<Map<String, String>> activities = new ArrayList<>();

        List<AppliedJob> recent =
                appliedJobRepository.findByCompanyEmailOrderByAppliedDateDesc(companyEmail)
                        .stream().limit(5).collect(Collectors.toList());

        for (AppliedJob app : recent) {
            Map<String, String> act = new HashMap<>();
            act.put("icon",        "bi-person-fill-add");
            act.put("iconBg",      "#e3f0ff");
            act.put("iconColor",   "#4a90e2");
            act.put("title",       app.getUserName() + " applied");
            act.put("description", "Applied for: " + app.getJobTitle());
            act.put("timeAgo",     timeAgo(app.getAppliedDate()));
            activities.add(act);
        }

        return activities;
    }

    // ─── Posted jobs with applicant count ────────────────────────
    public List<Map<String, Object>> getPostedJobsSummary(String companyEmail) {
        List<Upload_Job> jobs = jobRepository.findByEmail(companyEmail);
        List<AppliedJob> allApps =
                appliedJobRepository.findByCompanyEmailOrderByAppliedDateDesc(companyEmail);

        List<Map<String, Object>> result = new ArrayList<>();

        for (Upload_Job job : jobs) {
            long count = allApps.stream()
                    .filter(a -> a.getJob() != null && a.getJob().getId().equals(job.getId()))
                    .count();

            Map<String, Object> m = new HashMap<>();
            m.put("role",          job.getRole());
            m.put("location",      job.getLocation());
            m.put("workType",      job.getWorkType());
            m.put("postedDate",    job.getPostedDate());
            m.put("applicantCount", count);
            result.add(m);
        }

        return result;
    }

    // ─── Helper: time ago ─────────────────────────────────────────
    private String timeAgo(Date date) {
        if (date == null) return "Unknown";
        long diff = System.currentTimeMillis() - date.getTime();
        long minutes = diff / 60000;
        if (minutes < 60)   return minutes + " min ago";
        long hours = minutes / 60;
        if (hours < 24)     return hours + " hours ago";
        long days = hours / 24;
        return days + " days ago";
    }
}


// =====================================================================
// ADD THIS METHOD to your existing CompanyController.java
// =====================================================================

/*


*/


// =====================================================================
// ADD TO UploadJobRepository.java:
//   List<Upload_Job> findByEmail(String email);
// =====================================================================
