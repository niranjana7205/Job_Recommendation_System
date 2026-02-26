package com.Job_Recommendation_System.Controller;

import com.Job_Recommendation_System.Model.*;
import com.Job_Recommendation_System.Repository.CompanyRepository;
import com.Job_Recommendation_System.Repository.UserRepository;
import com.Job_Recommendation_System.Service.CompanyDashboardService;
import com.Job_Recommendation_System.Service.EmailService;
import com.Job_Recommendation_System.Service.UserDashboardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Date;
import java.util.List;
import java.util.Map;

@Controller
public class HomeController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private EmailService emailService;

    @Autowired
    private CompanyRepository companyRepository;

    @Autowired
    private UserDashboardService userDashboardService;

    @Autowired
    private CompanyDashboardService companyDashboardService;

    @GetMapping("/")
    public String Home(){
        return "index";
    }

    @GetMapping("/User_Register")
    public String UserRegister(){
        return "User_Register";
    }


    @PostMapping("/UserRegister")
    public String registerUser(
            @RequestParam String fullname,
            @RequestParam String email,
            @RequestParam("Mobile") String mobile,
            @RequestParam String password,
            @RequestParam("Dob") String dob,
            @RequestParam("Address") String address,
            @RequestParam String lat,
            @RequestParam String lan,
            @RequestParam MultipartFile profileImage,
            HttpServletRequest request
    ) throws IOException {

        if (userRepository.existsByEmail(email)) {
            request.setAttribute("msg", "User email already registered!");
            return "User_Register";
        }

        User user = new User();
        user.setFullname(fullname);
        user.setEmail(email);
        user.setMobile(mobile);
        user.setPassword(password);
        user.setDob(dob);
        user.setAddress(address);
        user.setLat(lat);
        user.setLan(lan);
        user.setStatus("PENDING");
        user.setProfileImage(profileImage.getBytes());
        user.setCreatedDate(LocalDateTime.now());

        userRepository.save(user);

        request.setAttribute("suc", "Successfully Registered.");

        return "User_Login";
    }

    @GetMapping("/User_Login")
    public String UserLogin(){
        return "User_Login";
    }

    @PostMapping("/SendSenderOTP")
    public String sendOtp(@RequestParam("email") String email, HttpServletRequest request, Model model) {

        User user = userRepository.findByEmail(email);
        if (user == null) {
            request.setAttribute("msg", "Email not registered!");
            model.addAttribute("bodyPage", "User_Login.jsp");
            model.addAttribute("currentPage", "User_Login");
            model.addAttribute("navPage", "Home_Nav.jsp");
            model.addAttribute("pageCss", "form.css");
            return "User_Login";
        }

        // generate 6-digit otp
        int otp = (int) (Math.random() * 900000) + 100000;

        // save in session
        request.getSession().setAttribute("loginOtp", otp);
        request.getSession().setAttribute("loginEmail", email);

        // send email
        emailService.sendEmail(email,
                "Your Login OTP",
                "Your OTP is: " + otp);

        request.setAttribute("stage", "otp");
        request.setAttribute("email", email);
        System.out.println("Your OTP is " +otp);

        model.addAttribute("bodyPage", "User_Login.jsp");
        model.addAttribute("currentPage", "User_Login");
        model.addAttribute("navPage", "Home_Nav.jsp");
        model.addAttribute("pageCss", "form.css");
        return "User_Login";
    }

    @PostMapping("/VerifyUserLogin")
    public String verifyLogin(
            @RequestParam("email") String email,
            @RequestParam("otp") String otp,
            @RequestParam("password") String password,
            HttpServletRequest request, Model model) {

        // Get OTP from session
        Object sessionOtp = request.getSession().getAttribute("loginOtp");
        Object sessionEmail = request.getSession().getAttribute("loginEmail");

        if (sessionOtp == null || sessionEmail == null) {
            request.setAttribute("msg", "Session expired! Try again.");
            model.addAttribute("bodyPage", "User_Login.jsp");
            model.addAttribute("currentPage", "User_Login");
            model.addAttribute("navPage", "Home_Nav.jsp");
            model.addAttribute("pageCss", "form.css");
            return "User_Login";
        }

        // Check OTP
        if (!otp.equals(String.valueOf(sessionOtp))) {
            request.setAttribute("msg", "Invalid OTP!");
            request.setAttribute("stage", "otp");
            request.setAttribute("email", email);
            model.addAttribute("bodyPage", "User_Login.jsp");
            model.addAttribute("currentPage", "User_Login");
            model.addAttribute("navPage", "Home_Nav.jsp");
            model.addAttribute("pageCss", "form.css");
            return "User_Login";
        }

        // Validate email & password
        User user = userRepository.findByEmail(email);
        if (user == null || !user.getPassword().equals(password)) {
            request.setAttribute("msg", "Invalid Password!");
            request.setAttribute("stage", "otp");
            request.setAttribute("email", email);

            model.addAttribute("bodyPage", "User_Login.jsp");
            model.addAttribute("currentPage", "User_Login");
            model.addAttribute("navPage", "Home_Nav.jsp");
            model.addAttribute("pageCss", "form.css");
            return "User_Login";
        }

        // Check approval
        if (!"YES".equals(user.getStatus())) {
            request.setAttribute("msg", "Admin has not approved your account.");

            model.addAttribute("bodyPage", "User_Login.jsp");
            model.addAttribute("currentPage", "User_Login");
            model.addAttribute("navPage", "Home_Nav.jsp");
            model.addAttribute("pageCss", "form.css");
            return "User_Login";
        }
        // Store login session

        HttpSession session = request.getSession();
        session.setAttribute("User_email", email);
        session.setAttribute("User_id", user.getId());
        session.setAttribute("User_name", user.getFullname());
        request.setAttribute("msg", "Successfully Login.");

        Long userId = (Long) session.getAttribute("User_id");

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

    @GetMapping("/Company_Register")
    public String CompanyRegister(){
        return "Company_Register";
    }

    @PostMapping("/CompanyRegister")
    public String registerCompany(
            @RequestParam String companyName,
            @RequestParam String companyEmail,
            @RequestParam String companyPhone,
            @RequestParam String companyWebsite,
            @RequestParam("Address") String address,
            @RequestParam String industryType,
            @RequestParam String hrName,
            @RequestParam String password,
            @RequestParam String lat,
            @RequestParam String lan,
            @RequestParam("companyLogo") MultipartFile companyLogo,
            Model model,
            HttpServletRequest request

    ) throws IOException {
        if (companyRepository.existsByCompanyEmail(companyEmail)) {
            request.setAttribute("msg", "Company email already registered!");
            return "Company_Register";
        }

        Company company = new Company();
        company.setCompanyName(companyName);
        company.setCompanyEmail(companyEmail);
        company.setCompanyPhone(companyPhone);
        company.setCompanyWebsite(companyWebsite);
        company.setAddress(address);
        company.setIndustryType(industryType);
        company.setHrName(hrName);
        company.setPassword(password);
        company.setLat(lat);
        company.setLan(lan);
        company.setCompanyLogo(companyLogo.getBytes());
        company.setStatus("PENDING");
        company.setCreatedDate(LocalDateTime.now());

        companyRepository.save(company);

        request.setAttribute("suc", "Successfully Registered.");
        return "Company_Login";
    }

    @GetMapping("/Company_Login")
    public String CompanyLogin(){
        return "Company_Login";
    }

    @PostMapping("/SendCompanyOTP")
    public String sendCompanyOtp(@RequestParam("email") String email, HttpServletRequest request, Model model) {

        Company company = companyRepository.findByCompanyEmail(email);
        if (company == null) {
            request.setAttribute("msg", "Email not registered!");
            model.addAttribute("bodyPage", "User_Login.jsp");
            model.addAttribute("currentPage", "User_Login");
            model.addAttribute("navPage", "Home_Nav.jsp");
            model.addAttribute("pageCss", "form.css");
            return "Company_Login";
        }

        // generate 6-digit otp
        int otp = (int) (Math.random() * 900000) + 100000;

        // save in session
        request.getSession().setAttribute("CompanyOtp", otp);
        request.getSession().setAttribute("CompanyEmail", email);

        // send email
        emailService.sendEmail(email,
                "Your Login OTP",
                "Your OTP is: " + otp);

        request.setAttribute("stage", "otp");
        request.setAttribute("email", email);
        System.out.println("Your OTP is " +otp);

        model.addAttribute("bodyPage", "User_Login.jsp");
        model.addAttribute("currentPage", "User_Login");
        model.addAttribute("navPage", "Home_Nav.jsp");
        model.addAttribute("pageCss", "form.css");
        return "Company_Login";
    }

    @PostMapping("/VerifyCompanyLogin")
    public String verifyCompanyLogin(
            @RequestParam("email") String email,
            @RequestParam("otp") String otp,
            @RequestParam("password") String password,
            HttpServletRequest request, Model model) {

        // Get OTP from session
        Object sessionOtp = request.getSession().getAttribute("CompanyOtp");
        Object sessionEmail = request.getSession().getAttribute("CompanyEmail");

        if (sessionOtp == null || sessionEmail == null) {
            request.setAttribute("msg", "Session expired! Try again.");
            model.addAttribute("bodyPage", "User_Login.jsp");
            model.addAttribute("currentPage", "User_Login");
            model.addAttribute("navPage", "Home_Nav.jsp");
            model.addAttribute("pageCss", "form.css");
            return "Company_Login";
        }

        // Check OTP
        if (!otp.equals(String.valueOf(sessionOtp))) {
            request.setAttribute("msg", "Invalid OTP!");
            request.setAttribute("stage", "otp");
            request.setAttribute("email", email);
            model.addAttribute("bodyPage", "User_Login.jsp");
            model.addAttribute("currentPage", "User_Login");
            model.addAttribute("navPage", "Home_Nav.jsp");
            model.addAttribute("pageCss", "form.css");
            return "Company_Login";
        }

        // Validate email & password
        Company company = companyRepository.findByCompanyEmail(email);
        if (company == null || !company.getPassword().equals(password)) {
            request.setAttribute("msg", "Invalid Password!");
            request.setAttribute("stage", "otp");
            request.setAttribute("email", email);

            model.addAttribute("bodyPage", "User_Login.jsp");
            model.addAttribute("currentPage", "User_Login");
            model.addAttribute("navPage", "Home_Nav.jsp");
            model.addAttribute("pageCss", "form.css");
            return "Company_Login";
        }

        // Check approval
        if (!"YES".equals(company.getStatus())) {
            request.setAttribute("msg", "Admin has not approved your account.");

            model.addAttribute("bodyPage", "User_Login.jsp");
            model.addAttribute("currentPage", "User_Login");
            model.addAttribute("navPage", "Home_Nav.jsp");
            model.addAttribute("pageCss", "form.css");
            return "Company_Login";
        }

        // Store login session
        HttpSession session = request.getSession();
        session.setAttribute("Company_email", company.getCompanyEmail());
        session.setAttribute("Company_id", company.getId());
        request.setAttribute("msg", "Successfully Login.");

        Company companya = companyRepository.findByCompanyEmail(email);
        model.addAttribute("company", companya);

        // ── Stats ──
        Map<String, Object> stats = companyDashboardService.getCompanyStats(email);
        model.addAllAttributes(stats);

        // ── Recent Applicants ──
        model.addAttribute("recentApplicants",
                companyDashboardService.getRecentApplicants(email));

        // ── Chart Data ──
        Map<String, Object> chartData = companyDashboardService.getChartData(email);
        model.addAttribute("chartLabels", chartData.get("labels"));
        model.addAttribute("chartData",   chartData.get("data"));

        // ── Activity Feed ──
        model.addAttribute("recentActivity",
                companyDashboardService.getRecentActivity(email));

        // ── Posted Jobs ──
        model.addAttribute("postedJobs",
                companyDashboardService.getPostedJobsSummary(email));


        return "Company_Home";
    }
}
