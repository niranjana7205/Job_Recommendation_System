<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Dashboard - JobMatch</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<link href="assets/css/nav.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', Arial, sans-serif;
            background-color: #f5f7fa;
            color: #333;
        }


        /* Main Container */
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px 20px;
            padding-top:140px;
        }

        /* Welcome Section */
        .welcome-section {
            background: white;
            padding: 30px;
            border-radius: 12px;
            margin-bottom: 30px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .welcome-text h1 {
            font-size: 28px;
            color: #1a1a1a;
            margin-bottom: 8px;
        }

        .welcome-text p {
            color: #666;
            font-size: 14px;
        }

        .profile-completion {
            text-align: center;
        }

        .progress-circle {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: conic-gradient(#4a90e2 0% var(--progress), #e0e0e0 var(--progress) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
        }

        .progress-inner {
            width: 65px;
            height: 65px;
            border-radius: 50%;
            background: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 18px;
            color: #4a90e2;
        }

        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 4px;
            height: 100%;
            background: linear-gradient(180deg, #4a90e2 0%, #357abd 100%);
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(74, 144, 226, 0.2);
        }

        .stat-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .stat-icon.blue { background: #e3f2fd; color: #4a90e2; }
        .stat-icon.green { background: #e8f5e9; color: #28a745; }
        .stat-icon.orange { background: #fff3e0; color: #ff9800; }
        .stat-icon.purple { background: #f3e5f5; color: #9c27b0; }

        .stat-number {
            font-size: 32px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 5px;
        }

        .stat-label {
            font-size: 14px;
            color: #666;
        }

        /* Section Headers */
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .section-title {
            font-size: 22px;
            font-weight: 600;
            color: #1a1a1a;
        }

        .view-all-link {
            color: #4a90e2;
            text-decoration: none;
            font-weight: 500;
            font-size: 14px;
        }

        /* Job Cards */
        .jobs-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }

        .job-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .job-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(74, 144, 226, 0.15);
        }

        .job-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
        }

        .job-title {
            font-size: 18px;
            font-weight: 600;
            color: #1a1a1a;
            margin-bottom: 5px;
        }

        .company-name {
            color: #666;
            font-size: 14px;
        }

        .match-badge {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            color: white;
            padding: 14px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .job-details {
            display: flex;
            gap: 15px;
            margin: 15px 0;
            flex-wrap: wrap;
        }

        .job-detail-item {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 13px;
            color: #666;
        }

        .job-detail-item i {
            color: #4a90e2;
        }

        .job-skills {
            margin: 15px 0;
        }

        .skill-tag {
            display: inline-block;
            background: #f0f7ff;
            color: #4a90e2;
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 12px;
            margin: 3px;
        }

        .job-actions {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }

        .btn {
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: 500;
            cursor: pointer;
            border: none;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }

        .btn-primary {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(74, 144, 226, 0.4);
        }

        .btn-outline {
            background: white;
            color: #4a90e2;
            border: 2px solid #4a90e2;
        }

        .btn-outline:hover {
            background: #f0f7ff;
        }

        /* Company Cards */
        .companies-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }

        .company-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            text-align: center;
            transition: all 0.3s ease;
        }

        .company-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(74, 144, 226, 0.15);
        }

        .company-logo {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            object-fit: cover;
            margin: 0 auto 15px;
            border: 3px solid #f0f0f0;
        }

        .company-name-title {
            font-size: 16px;
            font-weight: 600;
            color: #1a1a1a;
            margin-bottom: 5px;
        }

        .company-industry {
            font-size: 13px;
            color: #666;
            margin-bottom: 10px;
        }

        .company-jobs {
            background: #f0f7ff;
            color: #4a90e2;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
        }

        /* Application Status */
        .applications-list {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .application-item {
            padding: 15px;
            border-bottom: 1px solid #f0f0f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .application-item:last-child {
            border-bottom: none;
        }

        .application-info h4 {
            font-size: 16px;
            margin-bottom: 5px;
        }

        .application-info p {
            font-size: 13px;
            color: #666;
        }

        .status-badge {
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .status-badge.applied {
            background: #fff3e0;
            color: #ff9800;
        }

        .status-badge.shortlisted {
            background: #e3f2fd;
            color: #4a90e2;
        }

        .status-badge.rejected {
            background: #ffebee;
            color: #dc3545;
        }

        .status-badge.selected {
            background: #e8f5e9;
            color: #28a745;
        }

        /* Chart Container */
        .chart-container {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 30px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .navmenu ul {
                flex-direction: column;
                gap: 5px;
            }

            .nav-container {
                flex-direction: column;
                height: auto;
                padding: 15px 20px;
            }

            .jobs-grid,
            .companies-grid {
                grid-template-columns: 1fr;
            }

            .welcome-section {
                flex-direction: column;
                gap: 20px;
                text-align: center;
            }
        }

        .wo\/4 {
                    width: 55%;
                  }
    </style>
</head>
<body>


 <!-- ===== Header Start ===== -->
    <header
  class="g s r vd ya cj"
  :class="{ 'hh sm _k dj bl ll' : stickyMenu }"
  @scroll.window="stickyMenu = (window.pageYOffset > 20) ? true : false"
>
  <div class="bb ze ki xn 2xl:ud-px-0 oo wf yf i">
    <div class="vd to/4 tc wf yf">
     <div class="logo-section">
                   <div class="logo-icon">
                     <i class="bi bi-stripe"></i>
                   </div>
                   <span class="logo-text">Skill Gap</span>
          </div>

      <!-- Hamburger Toggle BTN -->
      <button class="po rc" @click="navigationOpen = !navigationOpen">
        <span class="rc i pf re pd">
          <span class="du-block h q vd yc">
            <span class="rc i r s eh um tg te rd eb ml jl dl" :class="{ 'ue el': !navigationOpen }"></span>
            <span class="rc i r s eh um tg te rd eb ml jl fl" :class="{ 'ue qr': !navigationOpen }"></span>
            <span class="rc i r s eh um tg te rd eb ml jl gl" :class="{ 'ue hl': !navigationOpen }"></span>
          </span>
          <span class="du-block h q vd yc lf">
            <span class="rc eh um tg ml jl el h na r ve yc" :class="{ 'sd dl': !navigationOpen }"></span>
            <span class="rc eh um tg ml jl qr h s pa vd rd" :class="{ 'sd rr': !navigationOpen }"></span>
          </span>
        </span>
      </button>
      <!-- Hamburger Toggle BTN -->
    </div>

    <div
      class="vd wo/4 sd qo f ho oo wf yf"
      :class="{ 'd hh rm sr td ud qg ug jc yh': navigationOpen }"
    >
      <nav>
        <ul class="tc _o sf yo cg ep">
           <li><a href="${pageContext.request.contextPath}/UserHome" class="xl mk">Home</a></li>
                     <li><a href="${pageContext.request.contextPath}/UpdateProfile" class="xl ">Update Profile</a></li>
                     <li><a href="${pageContext.request.contextPath}/viewJobs" class="xl ">Job Details</a></li>
                     <li><a href="${pageContext.request.contextPath}/ApplicationStatus" class="xl">Application Status</a></li>
                     <li><a href="${pageContext.request.contextPath}/User_Chat_Requests" class="xl">Chat</a></li>
                     <li><a href="${pageContext.request.contextPath}/" class="xl">Logout</a></li>
        </ul>
      </nav>
    </div>
  </div>
</header>

    <!-- ===== Header End ===== -->


    <!-- Main Container -->
    <div class="main-container">

        <!-- Welcome Section -->
        <div class="welcome-section">
            <div class="welcome-text">
                <h1>Welcome back, ${userName}! 👋</h1>
                <p>Here are your personalized job recommendations</p>
            </div>
            <div class="profile-completion">
                <div class="progress-circle" style="--progress: ${profileCompletion}%">
                    <div class="progress-inner">${profileCompletion}%</div>
                </div>
                <p style="margin-top: 10px; font-size: 13px; color: #666;">Profile Complete</p>
            </div>
        </div>

        <!-- Stats Grid -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${totalApplications}</div>
                        <div class="stat-label">Total Applications</div>
                    </div>
                    <div class="stat-icon blue">
                        <i class="bi bi-file-earmark-text-fill"></i>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${matchingJobs}</div>
                        <div class="stat-label">Jobs Matching Your Skills</div>
                    </div>
                    <div class="stat-icon green">
                        <i class="bi bi-check-circle-fill"></i>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${shortlistedCount}</div>
                        <div class="stat-label">Shortlisted</div>
                    </div>
                    <div class="stat-icon orange">
                        <i class="bi bi-star-fill"></i>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${availableJobs}</div>
                        <div class="stat-label">Available Jobs</div>
                    </div>
                    <div class="stat-icon purple">
                        <i class="bi bi-briefcase-fill"></i>
                    </div>
                </div>
            </div>
        </div>

        <!-- Recommended Jobs -->
        <div class="section-header">
            <h2 class="section-title">Recommended Jobs for You</h2>
            <a href="${pageContext.request.contextPath}/BrowseJobs" class="view-all-link">
                View All Jobs <i class="bi bi-arrow-right"></i>
            </a>
        </div>

        <div class="jobs-grid">
            <c:choose>
                <c:when test="${not empty recommendedJobs}">
                    <c:forEach items="${recommendedJobs}" var="job">
                        <div class="job-card" onclick="location.href='${pageContext.request.contextPath}/jobDetails?jobId=${job.jobId}'">
                            <div class="job-header">
                                <div>
                                    <h3 class="job-title">${job.jobTitle}</h3>
                                    <p class="company-name">${job.companyName}</p>
                                </div>

                            </div>

                            <div class="job-details">
                                <span class="job-detail-item">
                                    <i class="bi bi-geo-alt-fill"></i> ${job.location}
                                </span>
                                <span class="job-detail-item">
                                    <i class="bi bi-currency-dollar"></i> ${job.salary}
                                </span>
                                <span class="job-detail-item">
                                    <i class="bi bi-briefcase"></i> ${job.experience}
                                </span>
                                <span class="job-detail-item">
                                    <i class="bi bi-laptop"></i> ${job.workType}
                                </span>
                            </div>

                            <div class="job-skills">
                                <c:forEach items="${job.skillsRequired.split(',')}" var="skill" end="4">
                                    <span class="skill-tag">${skill.trim()}</span>
                                </c:forEach>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div style="grid-column: 1 / -1; text-align: center; padding: 40px;">
                        <i class="bi bi-search" style="font-size: 48px; color: #ccc;"></i>
                        <p style="margin-top: 15px; color: #666;">No job recommendations available yet. Update your profile to get better matches!</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Top Companies -->
        <div class="section-header">
            <h2 class="section-title">Top Hiring Companies</h2>
            <a href="${pageContext.request.contextPath}/Companies" class="view-all-link">
                View All <i class="bi bi-arrow-right"></i>
            </a>
        </div>

        <div class="companies-grid">
            <c:forEach items="${topCompanies}" var="company">
                <div class="company-card">
                    <c:choose>
                        <c:when test="${not empty company.logoBase64}">
                            <img src="data:image/jpeg;base64,${company.logoBase64}" class="company-logo" alt="${company.companyName}">
                        </c:when>
                        <c:otherwise>
                            <div class="company-logo" style="background: #f0f0f0; display: flex; align-items: center; justify-content: center;">
                                <i class="bi bi-building" style="font-size: 32px; color: #999;"></i>
                            </div>
                        </c:otherwise>
                    </c:choose>
                    <h4 class="company-name-title">${company.companyName}</h4>
                    <p class="company-industry">${company.industryType}</p>
                    <span class="company-jobs">${company.activeJobs} Active Jobs</span>
                </div>
            </c:forEach>
        </div>

        <!-- Application Status Chart and Recent Applications -->
        <div style="display: grid; grid-template-columns: 1fr 2fr; gap: 20px; margin-bottom: 30px;">
            <!-- Status Chart -->
            <div class="chart-container">
                <h3 class="section-title" style="margin-bottom: 20px;">Application Status</h3>
                <canvas id="statusChart"></canvas>
            </div>

            <!-- Recent Applications -->
            <div class="applications-list">
                <h3 class="section-title" style="margin-bottom: 20px;">Recent Applications</h3>
                <c:choose>
                    <c:when test="${not empty recentApplications}">
                        <c:forEach items="${recentApplications}" var="app">
                            <div class="application-item">
                                <div class="application-info">
                                    <h4>${app.jobTitle}</h4>
                                    <p>${app.companyName} • Applied <fmt:formatDate value="${app.appliedDate}" pattern="MMM dd, yyyy"/></p>
                                </div>
                                <span class="status-badge ${app.applicationStatus.toLowerCase()}">${app.applicationStatus}</span>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div style="text-align: center; padding: 40px; color: #999;">
                            <i class="bi bi-inbox" style="font-size: 48px;"></i>
                            <p style="margin-top: 10px;">No applications yet. Start applying to jobs!</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

    </div>

    <script>
        // Application Status Chart (Doughnut Chart)
        const statusCtx = document.getElementById('statusChart').getContext('2d');
        const statusChart = new Chart(statusCtx, {
            type: 'doughnut',
            data: {
                labels: ['Pending', 'Shortlisted', 'Rejected', 'Selected'],
                datasets: [{
                    data: [${pendingCount}, ${shortlistedCount}, ${rejectedCount}, ${selectedCount}],
                    backgroundColor: [
                        '#ff9800',
                        '#4a90e2',
                        '#dc3545',
                        '#28a745'
                    ]
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: true,
                plugins: {
                    legend: {
                        display: true,
                        position: 'bottom'
                    }
                }
            }
        });
    </script>

</body>
</html>
