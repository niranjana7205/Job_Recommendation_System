package com.Job_Recommendation_System.Controller;

import com.Job_Recommendation_System.Model.ActivityDTO;
import com.Job_Recommendation_System.Model.ApplicationDTO;
import com.Job_Recommendation_System.Model.Company;
import com.Job_Recommendation_System.Model.User;
import com.Job_Recommendation_System.Repository.CompanyRepository;
import com.Job_Recommendation_System.Repository.UserRepository;
import com.Job_Recommendation_System.Service.DashboardService;
import com.google.gson.Gson;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;

@Controller
public class AdminController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private CompanyRepository companyRepository;

    @Autowired
    private DashboardService dashboardService;

    @GetMapping("/AdminLogin")
    public String AdminLog(){
        return "Admin_Login";
    }

    @PostMapping("/Admin_Login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        HttpSession session, Model model, HttpServletRequest request,@RequestParam(value = "filter", defaultValue = "week") String filter) {

        if ("Admin".equals(username) && "Admin".equals(password)) {

            session.setAttribute("adminUser", username);
            session.setAttribute("adminlogin", true);
            request.setAttribute("msg", "Admin Login Successfully ✅");
            LocalDate endDate = LocalDate.now();
            LocalDate startDate = getStartDate(filter);

            // 1. Get Statistics
            Map<String, Object> statistics = dashboardService.getStatistics(startDate, endDate);
            model.addAllAttributes(statistics);

            // 2. Get Chart Data
            Map<String, Object> chartData = dashboardService.getChartData();

            // Convert chart data to JSON for JavaScript
            Gson gson = new Gson();
            model.addAttribute("chartLabels", gson.toJson(chartData.get("labels")));
            model.addAttribute("userChartData", gson.toJson(chartData.get("userCounts")));
            model.addAttribute("jobChartData", gson.toJson(chartData.get("jobCounts")));

            // 3. Get Recent Applications
            List<ApplicationDTO> recentApplications = dashboardService.getRecentApplications();
            model.addAttribute("recentApplications", recentApplications);

            // 4. Get Recent Activities
            List<ActivityDTO> recentActivities = dashboardService.getRecentActivities();
            model.addAttribute("recentActivities", recentActivities);

            model.addAttribute("currentFilter", filter);

            // Return the JSP view name (without .jsp extension)
            return "Admin_Home";

        } else {
            session.setAttribute("loginError", true);
            request.setAttribute("msg", "Invalid Username And Password");
            return "Admin_Login";
        }
    }
    @GetMapping("/Admin_Home")
    public String adminHome(@RequestParam(value = "filter", defaultValue = "week") String filter,
                            Model model) {

        try {
            // Get filter date range
            LocalDate endDate = LocalDate.now();
            LocalDate startDate = getStartDate(filter);

            // 1. Get Statistics
            Map<String, Object> statistics = dashboardService.getStatistics(startDate, endDate);
            model.addAllAttributes(statistics);

            // 2. Get Chart Data
            Map<String, Object> chartData = dashboardService.getChartData();

            // Convert chart data to JSON for JavaScript
            Gson gson = new Gson();
            model.addAttribute("chartLabels", gson.toJson(chartData.get("labels")));
            model.addAttribute("userChartData", gson.toJson(chartData.get("userCounts")));
            model.addAttribute("jobChartData", gson.toJson(chartData.get("jobCounts")));

            // 3. Get Recent Applications
            List<ApplicationDTO> recentApplications = dashboardService.getRecentApplications();
            model.addAttribute("recentApplications", recentApplications);

            // 4. Get Recent Activities
            List<ActivityDTO> recentActivities = dashboardService.getRecentActivities();
            model.addAttribute("recentActivities", recentActivities);

            model.addAttribute("currentFilter", filter);

            // Return the JSP view name (without .jsp extension)
            return "Admin_Home";

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "Error loading dashboard: " + e.getMessage());
            return "error";
        }
    }

    private LocalDate getStartDate(String filter) {
        LocalDate today = LocalDate.now();
        switch (filter) {
            case "today":
                return today;
            case "week":
                return today.minusDays(7);
            case "month":
                return today.minusDays(30);
            default:
                return LocalDate.of(2020, 1, 1); // All time
        }
    }


    @GetMapping("/User_Approval")
    public String UserApproval(HttpServletRequest request,Model model){
        List<User> pendingUsers = userRepository.findByStatus("PENDING");
        request.setAttribute("pendingUsers", pendingUsers);

        return "User_Approval";

    }

    @PostMapping("/updateUserStatus")
    public String updateUserStatus(@RequestParam("userId") Long userId,
                                   @RequestParam("action") String action,
                                   HttpServletRequest request, Model model) {

        User user = userRepository.findById(userId).orElse(null);
        if (user != null) {
            if ("approve".equalsIgnoreCase(action)) {
                user.setStatus("YES");
                request.setAttribute("msg", "User Approved!!");
            } else if ("reject".equalsIgnoreCase(action)) {
                user.setStatus("REJECTED");
                request.setAttribute("msg", "User Rejected!!");

            }
            userRepository.save(user);
        }

        List<User> pendingUsers = userRepository.findByStatus("PENDING");
        request.setAttribute("pendingUsers", pendingUsers);

        return "User_Approval";
    }

    @GetMapping("/Company_Approval")
    public String companyapproval(HttpServletRequest request,Model model){
        List<Company> pendingCompany = companyRepository.findByStatus("PENDING");
        request.setAttribute("pendingCompany", pendingCompany);

        return "Company_Approval";

    }

    @PostMapping("/updateCompanyStatus")
    public String updateCompanyStatus(@RequestParam("companyId") Long companyId,
                                   @RequestParam("action") String action,
                                   HttpServletRequest request, Model model) {

        Company company = companyRepository.findById(companyId).orElse(null);
        if (company != null) {
            if ("approve".equalsIgnoreCase(action)) {
                company.setStatus("YES");
                request.setAttribute("msg", "Company Approved!!");
            } else if ("reject".equalsIgnoreCase(action)) {
                company.setStatus("REJECTED");
                request.setAttribute("msg", "Company Rejected!!");

            }
            companyRepository.save(company);
        }

        List<Company> pendingCompany = companyRepository.findByStatus("PENDING");
        request.setAttribute("pendingCompany", pendingCompany);

        return "Company_Approval";
    }

}
