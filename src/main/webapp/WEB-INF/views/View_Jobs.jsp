<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Jobs</title>
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="icon" href="favicon.ico"><link href="assets/css/nav.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', Arial, sans-serif;
            background-color: #f2f4f7;
            color: #333;
        }

        /* Header Section */
        .header {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            padding: 20px 0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            padding-top: 150px;
        }

        .header-content {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .header h1 {
            color: white;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        /* Search Bar */
        .search-container {
            background: white;
            border-radius: 8px;
            padding: 15px;
            display: grid;
            grid-template-columns: 2fr 1.5fr 1fr auto;
            gap: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        .search-input-group {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px 15px;
            border: 1px solid #d0d5dd;
            border-radius: 6px;
            background-color: #f9fafb;
        }

        .search-input-group i {
            color: #666;
            font-size: 18px;
        }

        .search-input-group input {
            border: none;
            outline: none;
            background: transparent;
            flex: 1;
            font-size: 14px;
        }

        .search-btn {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            color: white;
            border: none;
            padding: 12px 35px;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .search-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(74, 144, 226, 0.4);
        }

        /* Main Container */
        .main-container {
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: 280px 1fr;
            gap: 25px;
        }

        /* Left Sidebar - Filters */
        .filters-sidebar {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.08);
            height: fit-content;
            position: sticky;
            top: 20px;
        }

        .filters-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f2f4f7;
        }

        .filters-header h3 {
            font-size: 18px;
            font-weight: 600;
        }

        .clear-filters {
            color: #4a90e2;
            font-size: 13px;
            cursor: pointer;
            text-decoration: none;
        }

        .clear-filters:hover {
            text-decoration: underline;
        }

        .filter-group {
            margin-bottom: 25px;
        }

        .filter-group h4 {
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 12px;
            color: #1a1a1a;
        }

        .filter-option {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 8px 0;
            cursor: pointer;
        }

        .filter-option input[type="checkbox"] {
            width: 18px;
            height: 18px;
            cursor: pointer;
            accent-color: #4a90e2;
        }

        .filter-option label {
            font-size: 14px;
            color: #333;
            cursor: pointer;
            flex: 1;
        }

        /* Salary Range */
        .salary-option {
            display: block;
            padding: 8px 0;
        }

        .salary-option input[type="radio"] {
            margin-right: 10px;
            accent-color: #4a90e2;
        }

        /* Job Results Section */
        .jobs-section {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .results-header {
            background: white;
            padding: 15px 20px;
            border-radius: 8px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 1px 3px rgba(0,0,0,0.08);
        }

        .results-count {
            font-size: 16px;
            font-weight: 600;
            color: #1a1a1a;
        }

        .sort-dropdown {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .sort-dropdown select {
            padding: 8px 12px;
            border: 1px solid #d0d5dd;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            background-color: white;
        }

        /* Job Card */
        .job-card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.08);
            border: 1px solid #e4e7ec;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .job-card:hover {
            box-shadow: 0 4px 12px rgba(0,0,0,0.12);
            border-color: #4a90e2;
            transform: translateY(-2px);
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
            margin-bottom: 8px;
        }

        .company-name {
            font-size: 15px;
            color: #666;
            margin-bottom: 5px;
        }

        .company-rating {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            font-size: 13px;
            color: #666;
        }

        .rating-stars {
            color: #ffa500;
        }

        .save-job-btn {
            background: none;
            border: 1px solid #d0d5dd;
            padding: 8px 12px;
            border-radius: 6px;
            cursor: pointer;
            color: #666;
            transition: all 0.3s ease;
        }

        .save-job-btn:hover {
            background-color: #f2f4f7;
            color: #4a90e2;
            border-color: #4a90e2;
        }

        .save-job-btn.saved {
            background-color: #4a90e2;
            color: white;
            border-color: #4a90e2;
        }

        .job-details {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-bottom: 15px;
        }

        .detail-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            color: #666;
        }

        .detail-item i {
            color: #4a90e2;
            font-size: 16px;
        }

        .job-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-bottom: 15px;
        }

        .tag {
            background-color: #e8f2ff;
            color: #4a90e2;
            padding: 5px 12px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: 500;
        }

        .tag.type-fulltime {
            background-color: #d4edda;
            color: #155724;
        }

        .tag.type-parttime {
            background-color: #fff3cd;
            color: #856404;
        }

        .tag.type-internship {
            background-color: #f8d7da;
            color: #721c24;
        }

        .job-description {
            color: #666;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 15px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .job-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid #f2f4f7;
        }

        .posted-date {
            font-size: 13px;
            color: #666;
        }

        .job-actions {
            display: flex;
            gap: 10px;
        }

        .btn-apply {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-apply:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 8px rgba(74, 144, 226, 0.4);
        }

        .btn-details {
            background: white;
            color: #4a90e2;
            border: 1px solid #4a90e2;
            padding: 10px 25px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-block;
        }

        .btn-details:hover {
            background-color: #4a90e2;
            color: white;
        }

        /* No Results */
        .no-results {
            background: white;
            padding: 60px 20px;
            text-align: center;
            border-radius: 8px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.08);
        }

        .no-results i {
            font-size: 64px;
            color: #d0d5dd;
            margin-bottom: 20px;
        }

        .no-results h3 {
            font-size: 20px;
            color: #1a1a1a;
            margin-bottom: 10px;
        }

        .no-results p {
            color: #666;
            font-size: 14px;
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .main-container {
                grid-template-columns: 1fr;
            }

            .filters-sidebar {
                position: static;
            }

            .search-container {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            .job-header {
                flex-direction: column;
                gap: 15px;
            }

            .job-footer {
                flex-direction: column;
                gap: 15px;
                align-items: flex-start;
            }

            .job-actions {
                width: 100%;
                flex-direction: column;
            }

            .btn-apply, .btn-details {
                width: 100%;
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
           <li><a href="${pageContext.request.contextPath}/UserHome" class="xl ">Home</a></li>
                     <li><a href="${pageContext.request.contextPath}/UpdateProfile" class="xl ">Update Profile</a></li>
                     <li><a href="${pageContext.request.contextPath}/viewJobs" class="xl mk">Job Details</a></li>
                     <li><a href="${pageContext.request.contextPath}/ApplicationStatus" class="xl">Application Status</a></li>
                     <li><a href="${pageContext.request.contextPath}/User_Chat_Requests" class="xl">Chat</a></li>
                     <li><a href="${pageContext.request.contextPath}/" class="xl">Logout</a></li>
        </ul>
      </nav>
    </div>
  </div>
</header>

    <!-- ===== Header End ===== -->

<!-- Header with Search Bar -->
<div class="header">
    <div class="header-content">
        <h1><i class="bi bi-briefcase"></i> Find Your Dream Job</h1>

        <!-- Search Bar -->
        <form action="viewJobs" method="get" id="searchForm">
            <div class="search-container">
                <div class="search-input-group">
                    <i class="bi bi-search"></i>
                    <input type="text" name="keyword" placeholder="Job title, keywords, or company" value="${param.keyword}">
                </div>

                <div class="search-input-group">
                    <i class="bi bi-geo-alt"></i>
                    <input type="text" name="location" placeholder="Location" value="${param.location}">
                </div>

                <div class="search-input-group">
                    <i class="bi bi-briefcase"></i>
                    <input type="text" name="experience" placeholder="Experience (years)" value="${param.experience}">
                </div>

                <button type="submit" class="search-btn">
                    <i class="bi bi-search"></i> Search
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Main Container -->
<div class="main-container">

    <!-- Left Sidebar - Filters -->
    <aside class="filters-sidebar">
        <div class="filters-header">
            <h3><i class="bi bi-funnel"></i> Filters</h3>
            <a href="viewJobs" class="clear-filters">Clear all</a>
        </div>

        <!-- Job Type Filter -->
        <div class="filter-group">
            <h4>Job Type</h4>
            <div class="filter-option">
                <input type="checkbox" id="fulltime" name="jobType" value="Full Time">
                <label for="fulltime">Full Time</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="parttime" name="jobType" value="Part Time">
                <label for="parttime">Part Time</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="internship" name="jobType" value="Internship">
                <label for="internship">Internship</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="contract" name="jobType" value="Contract">
                <label for="contract">Contract</label>
            </div>
        </div>

        <!-- Work Type Filter -->
        <div class="filter-group">
            <h4>Work Mode</h4>
            <div class="filter-option">
                <input type="checkbox" id="remote" name="workType" value="Remote">
                <label for="remote">Remote / Work from Home</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="onsite" name="workType" value="On-site">
                <label for="onsite">On-site / Office</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="hybrid" name="workType" value="Hybrid">
                <label for="hybrid">Hybrid</label>
            </div>
        </div>

        <!-- Experience Filter -->
        <div class="filter-group">
            <h4>Experience</h4>
            <div class="filter-option">
                <input type="checkbox" id="fresher" name="experienceFilter" value="0">
                <label for="fresher">Fresher (0-1 years)</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="exp1-3" name="experienceFilter" value="1-3">
                <label for="exp1-3">1-3 years</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="exp3-5" name="experienceFilter" value="3-5">
                <label for="exp3-5">3-5 years</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="exp5-10" name="experienceFilter" value="5-10">
                <label for="exp5-10">5-10 years</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="exp10plus" name="experienceFilter" value="10+">
                <label for="exp10plus">10+ years</label>
            </div>
        </div>

        <!-- Salary Filter -->
        <div class="filter-group">
            <h4>Salary (in Lakhs)</h4>
            <label class="salary-option">
                <input type="radio" name="salary" value="0-3">
                0-3 Lakhs
            </label>
            <label class="salary-option">
                <input type="radio" name="salary" value="3-6">
                3-6 Lakhs
            </label>
            <label class="salary-option">
                <input type="radio" name="salary" value="6-10">
                6-10 Lakhs
            </label>
            <label class="salary-option">
                <input type="radio" name="salary" value="10-15">
                10-15 Lakhs
            </label>
            <label class="salary-option">
                <input type="radio" name="salary" value="15+">
                15+ Lakhs
            </label>
        </div>

    </aside>

    <!-- Right Section - Job Listings -->
    <section class="jobs-section">

        <!-- Results Header -->
        <div class="results-header">
            <div class="results-count">
                <c:choose>
                    <c:when test="${empty jobs}">
                        No jobs found
                    </c:when>
                    <c:otherwise>
                        Showing ${jobs.size()} jobs
                    </c:otherwise>
                </c:choose>
            </div>
            <div class="sort-dropdown">
                <label for="sortBy">Sort by:</label>
                <select id="sortBy" onchange="sortJobs(this.value)">
                    <option value="recent">Most Recent</option>
                    <option value="relevant">Most Relevant</option>
                    <option value="salary-high">Salary: High to Low</option>
                    <option value="salary-low">Salary: Low to High</option>
                </select>
            </div>
        </div>

        <!-- Job Cards -->
        <c:choose>
            <c:when test="${empty jobs}">
                <div class="no-results">
                    <i class="bi bi-search"></i>
                    <h3>No jobs found</h3>
                    <p>Try adjusting your search or filters to find what you're looking for.</p>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach items="${jobs}" var="job">
                    <div class="job-card" onclick="location.href='jobDetails?jobId=${job.id}'">
                        <div class="job-header">
                            <div>
                                <h2 class="job-title">${job.role}</h2>
                                <div class="company-name">${job.company}</div>

                            </div>
                            <button class="save-job-btn" onclick="event.stopPropagation(); saveJob(${job.id}, this)">
                                <i class="bi bi-bookmark"></i>
                            </button>
                        </div>

                        <div class="job-details">
                            <div class="detail-item">
                                <i class="bi bi-briefcase"></i>
                                <span>${job.experience}</span>
                            </div>
                            <div class="detail-item">
                                <i class="bi bi-currency-rupee"></i>
                                <span>${job.salary}</span>
                            </div>
                            <div class="detail-item">
                                <i class="bi bi-geo-alt"></i>
                                <span>${job.location}</span>
                            </div>
                            <c:if test="${not empty job.duration}">
                                <div class="detail-item">
                                    <i class="bi bi-clock"></i>
                                    <span>${job.duration}</span>
                                </div>
                            </c:if>
                        </div>

                        <div class="job-tags">
                            <c:if test="${not empty job.type}">
                                <span class="tag type-${job.type.toLowerCase().replace(' ', '')}">${job.type}</span>
                            </c:if>
                            <c:if test="${not empty job.workType}">
                                <span class="tag">${job.workType}</span>
                            </c:if>
                            <c:if test="${not empty job.lastDate}">
                                <span class="tag">Apply by: ${job.lastDate}</span>
                            </c:if>
                        </div>

                        <c:if test="${not empty job.description}">
                            <div class="job-description">
                                ${job.description}
                            </div>
                        </c:if>

                        <div class="job-footer">
                            <div class="posted-date">
                                <i class="bi bi-clock"></i>
                                Posted: <fmt:formatDate value="${job.postedDate}" pattern="dd MMM yyyy" />
                            </div>
                            <div class="job-actions">
                                <a href="jobDetails?jobId=${job.id}" class="btn-details" onclick="event.stopPropagation()">
                                    View Details
                                </a>
                                <button class="btn-apply" onclick="applyJobJS(${job.id})">
                                    Apply Now
                                </button>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>

    </section>

</div>


<script>
    // Filter functionality
    document.querySelectorAll('.filter-option input[type="checkbox"], .salary-option input[type="radio"]').forEach(filter => {
        filter.addEventListener('change', function() {
            applyFilters();
        });
    });

    function applyFilters() {
            const jobType = Array.from(document.querySelectorAll('input[name="jobType"]:checked')).map(e => e.value);
            const workType = Array.from(document.querySelectorAll('input[name="workType"]:checked')).map(e => e.value);
            const experience = Array.from(document.querySelectorAll('input[name="experienceFilter"]:checked')).map(e => e.value);
            const salary = document.querySelector('input[name="salary"]:checked')?.value;

            // Build query string
            const params = new URLSearchParams(window.location.search);

            // Add filters to URL
            if (jobType.length) params.set('jobType', jobType.join(','));
            else params.delete('jobType');

            if (workType.length) params.set('workType', workType.join(','));
            else params.delete('workType');

            if (experience.length) params.set('experienceFilter', experience.join(','));
            else params.delete('experienceFilter');

            if (salary) params.set('salary', salary);
            else params.delete('salary');

            // Reload page with filters
            window.location.href = 'viewJobs?' + params.toString();
        }

    function sortJobs(sortBy) {
        const params = new URLSearchParams(window.location.search);
        params.set('sortBy', sortBy);
        window.location.href = 'viewJobs?' + params.toString();
    }

    function saveJob(jobId, button) {
        // Toggle saved state
        button.classList.toggle('saved');

        // Send AJAX request to save job
        fetch('/saveJob', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({ jobId: jobId })
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                if (button.classList.contains('saved')) {
                    button.innerHTML = '<i class="bi bi-bookmark-fill"></i>';
                } else {
                    button.innerHTML = '<i class="bi bi-bookmark"></i>';
                }
            }
        })
        .catch(error => console.error('Error:', error));
    }

    function applyJob(jobId) {
        // Redirect to apply page or show apply modal
        window.location.href = 'applyJob?jobId=' + jobId;
    }

    // Restore filter states from URL on page load
    window.addEventListener('DOMContentLoaded', function() {
        const params = new URLSearchParams(window.location.search);

        // Restore work mode filters
        const workMode = params.get('workMode');
        if (workMode) {
            workMode.split(',').forEach(value => {
                const checkbox = document.getElementById(value);
                if (checkbox) checkbox.checked = true;
            });
        }

        // Restore experience filters
        const experience = params.get('experienceFilter');
        if (experience) {
            experience.split(',').forEach(value => {
                const checkbox = document.querySelector(`input[name="experience"][value="${value}"]`);
                if (checkbox) checkbox.checked = true;
            });
        }

        // Restore salary filter
        const salary = params.get('salary');
        if (salary) {
            const radio = document.querySelector(`input[name="salary"][value="${salary}"]`);
            if (radio) radio.checked = true;
        }

        // Restore job type filters
        const jobType = params.get('jobType');
        if (jobType) {
            jobType.split(',').forEach(value => {
                const checkbox = document.getElementById(value);
                if (checkbox) checkbox.checked = true;
            });
        }

        // Restore company type filters
        const companyType = params.get('companyType');
        if (companyType) {
            companyType.split(',').forEach(value => {
                const checkbox = document.getElementById(value);
                if (checkbox) checkbox.checked = true;
            });
        }

        // Restore education filters
        const education = params.get('education');
        if (education) {
            education.split(',').forEach(value => {
                const checkbox = document.getElementById(value);
                if (checkbox) checkbox.checked = true;
            });
        }

        // Restore sort option
        const sortBy = params.get('sortBy');
        if (sortBy) {
            document.getElementById('sortBy').value = sortBy;
        }
    });
</script>

</body>
</html>
