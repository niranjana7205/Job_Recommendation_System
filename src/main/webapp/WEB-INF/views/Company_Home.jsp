<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Company Dashboard - JobMatch</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<link href="assets/css/nav.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Inter', Arial, sans-serif;
            background-color: #f5f7fa;
            color: #333;
        }


        /* ── Main Container ── */
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px 20px 50px;
             padding-top: 150px;
        }

        /* ── Welcome Banner ── */
        .welcome-section {
            background: white;
            border-radius: 12px;
            padding: 28px 30px;
            margin-bottom: 28px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .welcome-left { display: flex; align-items: center; gap: 18px; }

        .company-logo-circle {
            width: 64px;
            height: 64px;
            border-radius: 12px;
            background: linear-gradient(135deg, #e3f0ff 0%, #cce0ff 100%);
            border: 2px solid #d0e4f8;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            color: #4a90e2;
            overflow: hidden;
            flex-shrink: 0;
        }

        .company-logo-circle img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .welcome-text h1 { font-size: 22px; font-weight: 700; color: #1a1a1a; margin-bottom: 4px; }
        .welcome-text p  { font-size: 14px; color: #666; }

        .welcome-right { display: flex; gap: 12px; flex-wrap: wrap; }

        .btn-primary-sm {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            color: white;
            padding: 10px 22px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 7px;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
        }

        .btn-primary-sm:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(74,144,226,0.4);
        }

        .btn-outline-sm {
            background: white;
            color: #4a90e2;
            padding: 10px 22px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 7px;
            transition: all 0.3s ease;
            border: 2px solid #4a90e2;
        }

        .btn-outline-sm:hover { background: #f0f7ff; }

        /* ── Stats Grid ── */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 28px;
        }

        .stat-card {
            background: white;
            padding: 24px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0; left: 0;
            width: 4px; height: 100%;
        }

        .stat-card.blue::before   { background: linear-gradient(180deg,#4a90e2,#357abd); }
        .stat-card.green::before  { background: linear-gradient(180deg,#28a745,#1e7e34); }
        .stat-card.orange::before { background: linear-gradient(180deg,#ff9800,#e65c00); }
        .stat-card.purple::before { background: linear-gradient(180deg,#9c27b0,#6a0080); }
        .stat-card.teal::before   { background: linear-gradient(180deg,#009688,#00695c); }
        .stat-card.red::before    { background: linear-gradient(180deg,#dc3545,#b02130); }

        .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(74,144,226,0.15);
        }

        .stat-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 12px;
        }

        .stat-icon {
            width: 48px; height: 48px;
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            font-size: 22px;
        }

        .stat-icon.blue   { background:#e3f2fd; color:#4a90e2; }
        .stat-icon.green  { background:#e8f5e9; color:#28a745; }
        .stat-icon.orange { background:#fff3e0; color:#ff9800; }
        .stat-icon.purple { background:#f3e5f5; color:#9c27b0; }
        .stat-icon.teal   { background:#e0f2f1; color:#009688; }
        .stat-icon.red    { background:#ffebee; color:#dc3545; }

        .stat-number { font-size: 30px; font-weight: 700; color: #1a1a1a; margin-bottom: 4px; }
        .stat-label  { font-size: 13px; color: #666; }

        /* ── Quick Actions ── */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 15px;
            margin-bottom: 28px;
        }

        .action-btn {
            background: white;
            padding: 22px 18px;
            border-radius: 12px;
            border: 2px solid #e8ecf0;
            text-align: center;
            text-decoration: none;
            color: #333;
            transition: all 0.3s ease;
            display: block;
        }

        .action-btn:hover {
            border-color: #4a90e2;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(74,144,226,0.15);
        }

        .action-btn i { font-size: 30px; color: #4a90e2; display: block; margin-bottom: 10px; }
        .action-btn span { font-weight: 600; font-size: 14px; display: block; }
        .action-btn small { font-size: 12px; color: #999; margin-top: 4px; display: block; }

        /* ── Charts Grid ── */
        .charts-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 20px;
            margin-bottom: 28px;
        }

        .chart-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .chart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .chart-title { font-size: 17px; font-weight: 600; color: #1a1a1a; }

        /* ── Table Section ── */
        .table-section {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 28px;
        }

        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            flex-wrap: wrap;
            gap: 12px;
        }

        .table-title { font-size: 17px; font-weight: 600; color: #1a1a1a; }

        .search-box { position: relative; width: 280px; }

        .search-box input {
            width: 100%;
            padding: 9px 14px 9px 38px;
            border: 1px solid #e0e0e0;
            border-radius: 6px;
            font-size: 14px;
            font-family: 'Inter', sans-serif;
            outline: none;
            transition: border-color 0.3s;
        }

        .search-box input:focus { border-color: #4a90e2; }

        .search-box i {
            position: absolute;
            left: 12px; top: 50%;
            transform: translateY(-50%);
            color: #999; font-size: 14px;
        }

        .view-all-link {
            color: #4a90e2;
            text-decoration: none;
            font-weight: 600;
            font-size: 13px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        table { width: 100%; border-collapse: collapse; }
        thead { background: #f8f9fa; }

        th {
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            color: #555;
            font-size: 13px;
            border-bottom: 2px solid #e8ecf0;
        }

        td {
            padding: 14px 15px;
            border-bottom: 1px solid #f0f0f0;
            font-size: 14px;
        }

        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #fafbff; }

        /* Status Badges */
        .badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
        }

        .badge-pending     { background:#fff3e0; color:#ff9800; }
        .badge-applied     { background:#fff3e0; color:#ff9800; }
        .badge-shortlisted { background:#e3f2fd; color:#4a90e2; }
        .badge-rejected    { background:#ffebee; color:#dc3545; }
        .badge-hired       { background:#e8f5e9; color:#28a745; }

        /* ── Bottom Grid ── */
        .bottom-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        /* ── Activity Feed ── */
        .activity-feed {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .section-title { font-size: 17px; font-weight: 600; color: #1a1a1a; margin-bottom: 18px; }

        .activity-item {
            display: flex;
            gap: 14px;
            padding: 14px 0;
            border-bottom: 1px solid #f5f5f5;
        }

        .activity-item:last-child { border-bottom: none; }

        .activity-icon {
            width: 38px; height: 38px;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 16px;
            flex-shrink: 0;
        }

        .activity-content h4 { font-size: 14px; font-weight: 600; margin-bottom: 3px; }
        .activity-content p  { font-size: 13px; color: #666; }
        .activity-time { font-size: 12px; color: #aaa; margin-top: 4px; }

        /* ── Jobs List ── */
        .jobs-list {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .job-item {
            padding: 14px 0;
            border-bottom: 1px solid #f5f5f5;
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 12px;
        }

        .job-item:last-child { border-bottom: none; }

        .job-item-title { font-size: 14px; font-weight: 600; color: #1a1a1a; margin-bottom: 4px; }
        .job-item-meta  { font-size: 12px; color: #888; display: flex; gap: 12px; flex-wrap: wrap; }
        .job-item-meta i { color: #4a90e2; margin-right: 3px; }

        .applicant-count {
            background: #e3f0ff;
            color: #4a90e2;
            font-size: 12px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 20px;
            white-space: nowrap;
        }

        /* ── Empty State ── */
        .empty-row td {
            text-align: center;
            padding: 40px;
            color: #aaa;
        }

        .empty-row i { font-size: 32px; display: block; margin-bottom: 8px; }

        /* ── Responsive ── */
        @media (max-width: 1024px) {
            .charts-grid { grid-template-columns: 1fr; }
            .bottom-grid  { grid-template-columns: 1fr; }
        }

        @media (max-width: 768px) {
            .nav-container { flex-direction: column; height: auto; padding: 15px; gap: 10px; }
            .navmenu ul    { flex-wrap: wrap; justify-content: center; }
            .stats-grid    { grid-template-columns: 1fr 1fr; }
            .welcome-section { flex-direction: column; }
            .search-box    { width: 100%; }
        }

        @media (max-width: 480px) {
            .stats-grid { grid-template-columns: 1fr; }
        }
         .wo\/4 {
                            width: 50%;
                          }
    </style>
</head>
<body>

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

                        <li><a href="${pageContext.request.contextPath}/CompanyHome" class="xl mk">Home</a></li>
                        <li><a href="${pageContext.request.contextPath}/UploadJob" class="xl ">Upload Job</a></li>
                        <li><a href="${pageContext.request.contextPath}/companyApplicants" class="xl">User Details</a></li>
                        <li><a href="${pageContext.request.contextPath}/shortlistedApplicants" class="xl">Shortlist</a></li>
                        <li><a href="${pageContext.request.contextPath}/Company_Chat_Requests" class="xl">Chat</a></li>
                        <li><a href="${pageContext.request.contextPath}/" class="xl">Logout</a></li>

            </ul>
          </nav>
        </div>
      </div>
    </header>

    <!-- ── Main Container ── -->
    <div class="main-container">

        <!-- ── Welcome Banner ── -->
        <div class="welcome-section">
            <div class="welcome-left">
                <div class="company-logo-circle">
                    <c:choose>
                        <c:when test="${not empty company.imageBase64}">
                            <img src="data:image/jpeg;base64,${company.imageBase64}" alt="Logo">
                        </c:when>
                        <c:otherwise>
                            <i class="bi bi-building-fill"></i>
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="welcome-text">
                    <h1>Welcome, ${company.companyName}! 👋</h1>
                    <p><i class="bi bi-geo-alt" style="color:#4a90e2;"></i> ${company.address}
                       &nbsp;|&nbsp;
                       <i class="bi bi-tags" style="color:#4a90e2;"></i> ${company.industryType}
                    </p>
                </div>
            </div>
            <div class="welcome-right">
                <a href="${pageContext.request.contextPath}/UploadJob" class="btn-primary-sm">
                    <i class="bi bi-plus-circle-fill"></i> Post New Job
                </a>
                <a href="${pageContext.request.contextPath}/companyApplicants" class="btn-outline-sm">
                    <i class="bi bi-people"></i> View Applicants
                </a>
            </div>
        </div>

        <!-- ── Stats Grid ── -->
        <div class="stats-grid">
            <div class="stat-card blue">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${totalJobsPosted != null ? totalJobsPosted : 0}</div>
                        <div class="stat-label">Total Jobs Posted</div>
                    </div>
                    <div class="stat-icon blue"><i class="bi bi-briefcase-fill"></i></div>
                </div>
            </div>

            <div class="stat-card green">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${totalApplicants != null ? totalApplicants : 0}</div>
                        <div class="stat-label">Total Applicants</div>
                    </div>
                    <div class="stat-icon green"><i class="bi bi-people-fill"></i></div>
                </div>
            </div>

            <div class="stat-card orange">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${pendingReview != null ? pendingReview : 0}</div>
                        <div class="stat-label">Pending Review</div>
                    </div>
                    <div class="stat-icon orange"><i class="bi bi-hourglass-split"></i></div>
                </div>
            </div>

            <div class="stat-card purple">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${shortlistedCount != null ? shortlistedCount : 0}</div>
                        <div class="stat-label">Shortlisted</div>
                    </div>
                    <div class="stat-icon purple"><i class="bi bi-star-fill"></i></div>
                </div>
            </div>

            <div class="stat-card teal">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${hiredCount != null ? hiredCount : 0}</div>
                        <div class="stat-label">Hired</div>
                    </div>
                    <div class="stat-icon teal"><i class="bi bi-person-check-fill"></i></div>
                </div>
            </div>

            <div class="stat-card red">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${rejectedCount != null ? rejectedCount : 0}</div>
                        <div class="stat-label">Rejected</div>
                    </div>
                    <div class="stat-icon red"><i class="bi bi-x-circle-fill"></i></div>
                </div>
            </div>
        </div>



        <!-- ── Charts ── -->
        <div class="charts-grid">
            <!-- Applications Over Time (Line chart) -->
            <div class="chart-card">
                <div class="chart-header">
                    <span class="chart-title">
                        <i class="bi bi-graph-up" style="color:#4a90e2;"></i>
                        Applications Received (Last 7 Days)
                    </span>
                </div>
                <canvas id="applicationsChart" height="100"></canvas>
            </div>

            <!-- Application Status (Doughnut) -->
            <div class="chart-card">
                <div class="chart-header">
                    <span class="chart-title">
                        <i class="bi bi-pie-chart-fill" style="color:#4a90e2;"></i>
                        Application Breakdown
                    </span>
                </div>
                <canvas id="statusChart"></canvas>
            </div>
        </div>

        <!-- ── Recent Applicants Table ── -->
        <div class="table-section">
            <div class="table-header">
                <span class="table-title">
                    <i class="bi bi-people-fill" style="color:#4a90e2;"></i>
                    Recent Applicants
                </span>
                <div style="display:flex; gap:15px; align-items:center; flex-wrap:wrap;">
                    <div class="search-box">
                        <i class="bi bi-search"></i>
                        <input type="text" id="searchInput"
                               placeholder="Search applicants..."
                               onkeyup="filterTable()">
                    </div>
                    <a href="${pageContext.request.contextPath}/companyApplicants" class="view-all-link">
                        View All <i class="bi bi-arrow-right"></i>
                    </a>
                </div>
            </div>

            <table id="applicantsTable">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Candidate</th>
                        <th>Job Title</th>
                        <th>Applied Date</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty recentApplicants}">
                            <c:forEach var="app" items="${recentApplicants}" varStatus="loop">
                                <tr>
                                    <td>${loop.index + 1}</td>
                                    <td>
                                        <div style="font-weight:600;">${app.userName}</div>
                                        <div style="font-size:12px; color:#888;">${app.userEmail}</div>
                                    </td>
                                    <td>${app.jobTitle}</td>
                                    <td>
                                        <fmt:formatDate value="${app.appliedDate}" pattern="MMM dd, yyyy"/>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${app.applicationStatus == 'SHORTLISTED'}">
                                                <span class="badge badge-shortlisted">Shortlisted</span>
                                            </c:when>
                                            <c:when test="${app.applicationStatus == 'REJECTED'}">
                                                <span class="badge badge-rejected">Rejected</span>
                                            </c:when>
                                            <c:when test="${app.applicationStatus == 'SELECTED'}">
                                                <span class="badge badge-hired">Hired</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-applied">Applied</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/companyApplicants"
                                           style="color:#4a90e2; font-size:13px; font-weight:600; text-decoration:none;">
                                            <i class="bi bi-eye"></i> View
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr class="empty-row">
                                <td colspan="6">
                                    <i class="bi bi-inbox"></i>
                                    No applicants yet. Post a job to start receiving applications.
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>

        <!-- ── Bottom Grid: Recent Activity + Posted Jobs ── -->
        <div class="bottom-grid">

            <!-- Activity Feed -->
            <div class="activity-feed">
                <div class="section-title">
                    <i class="bi bi-activity" style="color:#4a90e2;"></i> Recent Activity
                </div>

                <c:choose>
                    <c:when test="${not empty recentActivity}">
                        <c:forEach var="act" items="${recentActivity}">
                            <div class="activity-item">
                                <div class="activity-icon"
                                     style="background:${act.iconBg}; color:${act.iconColor};">
                                    <i class="bi ${act.icon}"></i>
                                </div>
                                <div class="activity-content">
                                    <h4>${act.title}</h4>
                                    <p>${act.description}</p>
                                    <div class="activity-time">
                                        <i class="bi bi-clock"></i> ${act.timeAgo}
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <!-- Static placeholders when no data -->
                        <div class="activity-item">
                            <div class="activity-icon" style="background:#e3f0ff; color:#4a90e2;">
                                <i class="bi bi-briefcase-fill"></i>
                            </div>
                            <div class="activity-content">
                                <h4>Post your first job</h4>
                                <p>Start attracting top candidates by posting a job opening.</p>
                                <div class="activity-time"><i class="bi bi-clock"></i> Just now</div>
                            </div>
                        </div>
                        <div class="activity-item">
                            <div class="activity-icon" style="background:#e8f5e9; color:#28a745;">
                                <i class="bi bi-person-check-fill"></i>
                            </div>
                            <div class="activity-content">
                                <h4>Account approved</h4>
                                <p>Your company account is active and ready to use.</p>
                                <div class="activity-time"><i class="bi bi-clock"></i> Today</div>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Posted Jobs Summary -->
            <div class="jobs-list">
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:18px;">
                    <div class="section-title" style="margin-bottom:0;">
                        <i class="bi bi-briefcase-fill" style="color:#4a90e2;"></i> Posted Jobs
                    </div>
                    <a href="${pageContext.request.contextPath}/UploadJob" class="view-all-link">
                        + Post New
                    </a>
                </div>

                <c:choose>
                    <c:when test="${not empty postedJobs}">
                        <c:forEach var="job" items="${postedJobs}" end="5">
                            <div class="job-item">
                                <div>
                                    <div class="job-item-title">${job.role}</div>
                                    <div class="job-item-meta">
                                        <span><i class="bi bi-geo-alt"></i>${job.location}</span>
                                        <span><i class="bi bi-laptop"></i>${job.workType}</span>
                                        <span><i class="bi bi-calendar3"></i>
                                            <fmt:formatDate value="${job.postedDate}" pattern="MMM dd"/>
                                        </span>
                                    </div>
                                </div>
                                <span class="applicant-count">
                                    ${job.applicantCount != null ? job.applicantCount : 0} applied
                                </span>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div style="text-align:center; padding:40px; color:#aaa;">
                            <i class="bi bi-folder-plus" style="font-size:40px; display:block; margin-bottom:10px;"></i>
                            <p>No jobs posted yet.</p>
                            <a href="${pageContext.request.contextPath}/UploadJob"
                               style="color:#4a90e2; font-weight:600; text-decoration:none; font-size:14px;">
                                Post your first job →
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

    </div><!-- /main-container -->

    <script>
        // ── Table Search ──
        function filterTable() {
            const input  = document.getElementById('searchInput').value.toLowerCase();
            const rows   = document.querySelectorAll('#applicantsTable tbody tr:not(.empty-row)');
            rows.forEach(row => {
                row.style.display = row.textContent.toLowerCase().includes(input) ? '' : 'none';
            });
        }

        // ── Line Chart: Applications over last 7 days ──
        const lineCtx = document.getElementById('applicationsChart').getContext('2d');
        new Chart(lineCtx, {
            type: 'line',
            data: {
                labels: ${chartLabels != null ? chartLabels : '["Mon","Tue","Wed","Thu","Fri","Sat","Sun"]'},
                datasets: [{
                    label: 'Applications',
                    data: ${chartData != null ? chartData : '[0,0,0,0,0,0,0]'},
                    borderColor: '#4a90e2',
                    backgroundColor: 'rgba(74,144,226,0.08)',
                    borderWidth: 2.5,
                    pointBackgroundColor: '#4a90e2',
                    pointRadius: 4,
                    tension: 0.4,
                    fill: true
                }]
            },
            options: {
                responsive: true,
                plugins: { legend: { display: false } },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: { stepSize: 1 },
                        grid: { color: '#f0f0f0' }
                    },
                    x: { grid: { display: false } }
                }
            }
        });

        // ── Doughnut Chart: Application Status ──
        const donutCtx = document.getElementById('statusChart').getContext('2d');
        new Chart(donutCtx, {
            type: 'doughnut',
            data: {
                labels: ['Applied', 'Shortlisted', 'Hired', 'Rejected'],
                datasets: [{
                    data: [
                        ${pendingReview   != null ? pendingReview   : 0},
                        ${shortlistedCount != null ? shortlistedCount : 0},
                        ${hiredCount      != null ? hiredCount      : 0},
                        ${rejectedCount   != null ? rejectedCount   : 0}
                    ],
                    backgroundColor: ['#ff9800','#4a90e2','#28a745','#dc3545'],
                    borderWidth: 2,
                    borderColor: '#fff'
                }]
            },
            options: {
                responsive: true,
                cutout: '65%',
                plugins: {
                    legend: { position: 'bottom', labels: { padding: 15, font: { size: 12 } } }
                }
            }
        });
    </script>
</body>
</html>
