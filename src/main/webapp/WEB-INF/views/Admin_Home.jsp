<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - JobMatch</title>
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

        /* Navigation Bar */
        .top-nav {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 1000;

        }

        .nav-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            height: 70px;
        }

        .logo {
            color: white;
            font-size: 24px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .logo i {
            font-size: 28px;
        }

        .navmenu ul {
            list-style: none;
            display: flex;
            gap: 5px;
            margin: 0;
            padding: 0;
        }

        .navmenu a {
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: 500;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .navmenu a:hover,
        .navmenu a.active {
            background: rgba(255, 255, 255, 0.2);
        }

        /* Main Container */
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px 20px;
            padding-top:150px;
        }

        /* Welcome Section */
        .welcome-section {
            background: white;
            padding: 30px;
            border-radius: 12px;
            margin-bottom: 30px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .welcome-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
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

        .filter-section {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .filter-btn {
            padding: 10px 18px;
            border: 2px solid #e0e0e0;
            background: white;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            color: #666;
        }

        .filter-btn:hover,
        .filter-btn.active {
            border-color: #4a90e2;
            background: #4a90e2;
            color: white;
        }

        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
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
        .stat-icon.red { background: #ffebee; color: #dc3545; }
        .stat-icon.teal { background: #e0f2f1; color: #009688; }

        .stat-number {
            font-size: 32px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 5px;
        }

        .stat-label {
            font-size: 14px;
            color: #666;
            margin-bottom: 10px;
        }

        .stat-change {
            font-size: 13px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .stat-change.positive {
            color: #28a745;
        }

        .stat-change.negative {
            color: #dc3545;
        }

        /* Charts Section */
        .charts-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 20px;
            margin-bottom: 30px;
        }

        .chart-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .chart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .chart-title {
            font-size: 18px;
            font-weight: 600;
            color: #1a1a1a;
        }

        .chart-dropdown {
            padding: 8px 12px;
            border: 1px solid #e0e0e0;
            border-radius: 6px;
            font-size: 13px;
            cursor: pointer;
        }

        /* Tables */
        .table-section {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 30px;
        }

        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .search-box {
            position: relative;
            width: 300px;
        }

        .search-box input {
            width: 100%;
            padding: 10px 15px 10px 40px;
            border: 1px solid #e0e0e0;
            border-radius: 6px;
            font-size: 14px;
        }

        .search-box i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #999;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: #f8f9fa;
        }

        th {
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            color: #555;
            font-size: 13px;
            border-bottom: 2px solid #e0e0e0;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #f0f0f0;
            font-size: 14px;
        }

        tr:hover {
            background: #f8f9fa;
        }

        .status-badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .status-badge.pending {
            background: #fff3e0;
            color: #ff9800;
        }

        .status-badge.approved {
            background: #e8f5e9;
            color: #28a745;
        }

        .status-badge.active {
            background: #e3f2fd;
            color: #4a90e2;
        }

        .status-badge.rejected {
            background: #ffebee;
            color: #dc3545;
        }

        /* Activity Feed */
        .activity-feed {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .activity-item {
            display: flex;
            gap: 15px;
            padding: 15px 0;
            border-bottom: 1px solid #f0f0f0;
        }

        .activity-item:last-child {
            border-bottom: none;
        }

        .activity-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .activity-content h4 {
            font-size: 14px;
            margin-bottom: 5px;
            color: #1a1a1a;
        }

        .activity-content p {
            font-size: 13px;
            color: #666;
        }

        .activity-time {
            font-size: 12px;
            color: #999;
            margin-top: 5px;
        }

        /* Quick Actions */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 30px;
        }

        .action-btn {
            background: white;
            padding: 20px;
            border-radius: 12px;
            border: 2px solid #e0e0e0;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            color: #333;
        }

        .action-btn:hover {
            border-color: #4a90e2;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(74, 144, 226, 0.2);
        }

        .action-btn i {
            font-size: 32px;
            color: #4a90e2;
            margin-bottom: 10px;
        }

        .action-btn span {
            display: block;
            font-weight: 600;
            font-size: 14px;
        }

        .no-data {
            text-align: center;
            padding: 40px;
            color: #999;
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .charts-grid {
                grid-template-columns: 1fr;
            }
        }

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

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .welcome-header {
                flex-direction: column;
                align-items: flex-start;
            }

            .filter-section {
                flex-wrap: wrap;
                width: 100%;
            }

            .search-box {
                width: 100%;
            }
        }
        .wo\/4 {
                width: 40%;
              }
    </style>
</head>
<body>

    <!-- Navigation -->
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
               <li><a href="${pageContext.request.contextPath}/Admin_Home" class="xl mk">Home</a></li>
               <li><a href="${pageContext.request.contextPath}/User_Approval" class="xl  ">User Approval</a></li>
               <li><a href="${pageContext.request.contextPath}/Company_Approval" class="xl  ${currentPage eq 'User_Login' ? 'active' : ''}">Company Approval</a></li>
               <li><a href="${pageContext.request.contextPath}/" class="xl">Logout</a></li>
            </ul>
          </nav>
        </div>
      </div>
    </header>

    <!-- Main Container -->
    <div class="main-container">

        <!-- Welcome Section -->
        <div class="welcome-section">
            <div class="welcome-header">
                <div class="welcome-text">
                    <h1>Welcome back, Admin! 👋</h1>
                    <p>Here's what's happening with your job portal today</p>
                </div>
                <div class="filter-section">
                    <button class="filter-btn" onclick="filterData('today')">Today</button>
                    <button class="filter-btn active" onclick="filterData('week')">7 Days</button>
                    <button class="filter-btn" onclick="filterData('month')">30 Days</button>
                    <button class="filter-btn" onclick="filterData('all')">All Time</button>
                </div>
            </div>
        </div>

        <!-- Stats Grid -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${totalUsers}</div>
                        <div class="stat-label">Total Users</div>
                        <div class="stat-change positive">
                            <i class="bi bi-arrow-up"></i>
                            <span>+${userGrowth}% this week</span>
                        </div>
                    </div>
                    <div class="stat-icon blue">
                        <i class="bi bi-people-fill"></i>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${totalCompanies}</div>
                        <div class="stat-label">Registered Companies</div>
                        <div class="stat-change positive">
                            <i class="bi bi-arrow-up"></i>
                            <span>+${companyGrowth}% this week</span>
                        </div>
                    </div>
                    <div class="stat-icon green">
                        <i class="bi bi-building-fill"></i>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${activeJobs}</div>
                        <div class="stat-label">Active Job Posts</div>
                        <div class="stat-change positive">
                            <i class="bi bi-arrow-up"></i>
                            <span>+${jobGrowth}% this week</span>
                        </div>
                    </div>
                    <div class="stat-icon orange">
                        <i class="bi bi-briefcase-fill"></i>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                    <div class="stat-header">
                    <div>
                        <div class="stat-number">${totalApplications}</div>
                        <div class="stat-label">Total Applications</div>
                        <div class="stat-change positive">
                            <i class="bi bi-arrow-up"></i>
                            <span>+${applicationGrowth}% this week</span>
                        </div>
                    </div>
                    <div class="stat-icon purple">
                        <i class="bi bi-file-earmark-text-fill"></i>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${shortlistedCount}</div>
                        <div class="stat-label">Shortlisted Candidates</div>
                        <div class="stat-change positive">
                            <i class="bi bi-arrow-up"></i>
                            <span>+${shortlistedGrowth}% this week</span>
                        </div>
                    </div>
                    <div class="stat-icon teal">
                        <i class="bi bi-check-circle-fill"></i>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-number">${pendingApprovals}</div>
                        <div class="stat-label">Pending Approvals</div>
                        <div class="stat-change ${pendingApprovals > 0 ? 'negative' : 'positive'}">
                            <i class="bi ${pendingApprovals > 0 ? 'bi-arrow-down' : 'bi-check'}"></i>
                            <span>${pendingApprovals > 0 ? 'Action required' : 'All clear'}</span>
                        </div>
                    </div>
                    <div class="stat-icon red">
                        <i class="bi bi-exclamation-circle-fill"></i>
                    </div>
                </div>
            </div>
        </div>

        <!-- Charts Grid -->
        <div class="charts-grid">
            <div class="chart-card">
                <div class="chart-header">
                    <h3 class="chart-title">User & Job Growth</h3>

                </div>
                <canvas id="growthChart"></canvas>
            </div>

            <div class="chart-card">
                <div class="chart-header">
                    <h3 class="chart-title">Application Status</h3>
                </div>
                <canvas id="statusChart"></canvas>
            </div>
        </div>

        <!-- Recent Activity & Latest Applications -->
        <div class="charts-grid">
            <div class="table-section">
                <div class="table-header">
                    <h3 class="chart-title">Latest Applications</h3>
                    <div class="search-box">
                        <i class="bi bi-search"></i>
                        <input type="text" placeholder="Search applications..." id="searchInput">
                    </div>
                </div>
                <c:choose>
                    <c:when test="${not empty recentApplications}">
                        <table>
                            <thead>
                                <tr>
                                    <th>Candidate</th>
                                    <th>Job Title</th>
                                    <th>Company</th>
                                    <th>Applied Date</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody id="applicationsTable">
                                <c:forEach items="${recentApplications}" var="app">
                                    <tr>
                                        <td>${app.candidateName}</td>
                                        <td>${app.jobTitle}</td>
                                        <td>${app.companyName}</td>
                                        <td>${app.appliedDate}</td>
                                        <td>
                                            <span class="status-badge ${app.status == 'Pending' ? 'pending' : app.status == 'Shortlisted' ? 'approved' : 'active'}">
                                                ${app.status}
                                            </span>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:when>
                    <c:otherwise>
                        <div class="no-data">
                            <i class="bi bi-inbox" style="font-size: 48px; color: #ccc;"></i>
                            <p>No applications yet</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="activity-feed">
                <h3 class="chart-title" style="margin-bottom: 20px;">Recent Activity</h3>

                <c:choose>
                    <c:when test="${not empty recentActivities}">
                        <c:forEach items="${recentActivities}" var="activity">
                            <div class="activity-item">
                                <div class="activity-icon ${activity.iconColor}">
                                    <i class="bi ${activity.icon}"></i>
                                </div>
                                <div class="activity-content">
                                    <h4>${activity.title}</h4>
                                    <p>${activity.description}</p>
                                    <div class="activity-time">${activity.timeAgo}</div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="no-data">
                            <i class="bi bi-clock-history" style="font-size: 48px; color: #ccc;"></i>
                            <p>No recent activity</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

    </div>

    <script>
        // Growth Chart (Line Chart) - Data from backend
        const growthCtx = document.getElementById('growthChart').getContext('2d');
        const growthChart = new Chart(growthCtx, {
            type: 'line',
            data: {
                labels: ${chartLabels},
                datasets: [{
                    label: 'New Users',
                    data: ${userChartData},
                    borderColor: '#4a90e2',
                    backgroundColor: 'rgba(74, 144, 226, 0.1)',
                    tension: 0.4,
                    fill: true
                }, {
                    label: 'Job Posts',
                    data: ${jobChartData},
                    borderColor: '#28a745',
                    backgroundColor: 'rgba(40, 167, 69, 0.1)',
                    tension: 0.4,
                    fill: true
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
                },
                scales: {
                    y: {
                        beginAtZero: true
                    }
                }
            }
        });

        // Status Chart (Doughnut Chart) - Data from backend
        const statusCtx = document.getElementById('statusChart').getContext('2d');
        const statusChart = new Chart(statusCtx, {
            type: 'doughnut',
            data: {
                labels: ['Pending', 'Shortlisted', 'Rejected', 'Hired'],
                datasets: [{
                    data: [${pendingCount}, ${shortlistedCount}, ${rejectedCount}, ${hiredCount}],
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

        // Filter functionality
        function filterData(period) {
            document.querySelectorAll('.filter-btn').forEach(btn => {
                btn.classList.remove('active');
            });

            event.target.classList.add('active');

            // Redirect with filter parameter
            window.location.href = '${pageContext.request.contextPath}/Admin_Home?filter=' + period;
        }

        // Search functionality for applications table
        document.getElementById('searchInput').addEventListener('keyup', function() {
            var searchText = this.value.toLowerCase();
            var rows = document.querySelectorAll('#applicationsTable tr');

            rows.forEach(function(row) {
                var text = row.textContent.toLowerCase();
                row.style.display = text.includes(searchText) ? '' : 'none';
            });
        });
    </script>

</body>
</html>
