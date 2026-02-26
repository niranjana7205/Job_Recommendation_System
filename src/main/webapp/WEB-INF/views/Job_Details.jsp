<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>${job.role} – Job Details</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="icon" href="favicon.ico"><link href="assets/css/nav.css" rel="stylesheet">
  <style>
    /* -------------------------------------------------- base -------------------------------------------------- */
    * { margin:0; padding:0; box-sizing:border-box; }

    body {
      font-family: 'Inter', Arial, sans-serif;
      background: #f2f4f7;
      color: #333;
      line-height: 1.6;
    }

    /* -------------------------------------------------- header -------------------------------------------------- */
    .header {
      background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
      padding: 36px 0 50px;                  /* extra bottom so card overlaps */
      box-shadow: 0 2px 8px rgba(0,0,0,.12);
      padding-top: 150px;
    }

    .header-inner {
      max-width: 1000px;
      margin: 0 auto;
      padding: 0 20px;
    }

    .breadcrumb {
      font-size: 13px;
      color: rgba(255,255,255,.75);
      margin-bottom: 14px;
    }

    .breadcrumb a {
      color: rgba(255,255,255,.85);
      text-decoration: none;
    }

    .breadcrumb a:hover { text-decoration: underline; }
    .breadcrumb span   { margin: 0 6px; }

    .header-title {
      color: #fff;
      font-size: 28px;
      font-weight: 600;
    }

    .header-subtitle {
      color: rgba(255,255,255,.88);
      font-size: 15px;
      margin-top: 6px;
    }

    /* -------------------------------------------------- layout -------------------------------------------------- */
    .page-body {
      max-width: 1000px;
      margin: -28px auto 40px;   /* pull up into header */
      padding: 0 20px;
      display: grid;
      grid-template-columns: 1fr 320px;
      gap: 24px;
      align-items: start;
    }

    /* -------------------------------------------------- cards -------------------------------------------------- */
    .card {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0,0,0,.08);
      border: 1px solid #e4e7ec;
      padding: 28px;
      margin-bottom: 20px;
    }

    .card-title {
      font-size: 17px;
      font-weight: 600;
      color: #1a1a1a;
      margin-bottom: 18px;
      padding-bottom: 12px;
      border-bottom: 2px solid #f2f4f7;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .card-title i { color: #4a90e2; font-size: 20px; }

    /* -------------------------------------------------- meta row (exp / salary / location …) -------------------------------------------------- */
    .meta-row {
      display: flex;
      flex-wrap: wrap;
      gap: 18px;
      margin-bottom: 22px;
    }

    .meta-item {
      display: flex;
      align-items: center;
      gap: 8px;
      font-size: 14px;
      color: #555;
    }

    .meta-item i {
      color: #4a90e2;
      font-size: 18px;
      min-width: 20px;
      text-align: center;
    }

    .meta-item .meta-label {
      font-size: 11px;
      text-transform: uppercase;
      letter-spacing: .6px;
      color: #999;
      display: block;
    }

    .meta-item .meta-value {
      font-weight: 600;
      color: #222;
      display: block;
    }

    /* -------------------------------------------------- tags -------------------------------------------------- */
    .tag-row   { display:flex; flex-wrap:wrap; gap:8px; margin-bottom:20px; }

    .tag {
      background: #e8f2ff;
      color: #4a90e2;
      padding: 5px 14px;
      border-radius: 16px;
      font-size: 13px;
      font-weight: 500;
    }

    .tag.green  { background:#d4edda; color:#155724; }
    .tag.orange { background:#fff3cd; color:#856404; }

    /* -------------------------------------------------- description / responsibilities -------------------------------------------------- */
    .section-text {
      font-size: 14px;
      color: #555;
      line-height: 1.75;
      white-space: pre-wrap;          /* keep line-breaks from textarea */
    }

    /* -------------------------------------------------- match progress -------------------------------------------------- */
    .match-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 10px;
    }

    .match-header span { font-size: 14px; font-weight: 600; color: #333; }

    .match-percent {
      font-size: 22px;
      font-weight: 700;
    }

    .match-percent.high   { color: #155724; }
    .match-percent.medium { color: #856404; }
    .match-percent.low    { color: #721c24; }

    /* native <progress> reset + custom */
    progress {
      -webkit-appearance: none;
      appearance: none;
      width: 100%;
      height: 12px;
      border-radius: 6px;
      background: #e4e7ec;
      overflow: hidden;
      margin-bottom: 8px;
    }

    progress::-webkit-progress-bar         { background:#e4e7ec; border-radius:6px; }
    progress::-webkit-progress-value       { border-radius:6px; transition: width .6s ease; }

    progress.high::-webkit-progress-value  { background: linear-gradient(90deg, #28a745, #20c997); }
    progress.medium::-webkit-progress-value{ background: linear-gradient(90deg, #ffc107, #fd7e14); }
    progress.low::-webkit-progress-value   { background: linear-gradient(90deg, #dc3545, #e74c3c); }

    /* Firefox */
    progress.high::-moz-progress-bar   { background: linear-gradient(90deg, #28a745, #20c997); border-radius:6px; }
    progress.medium::-moz-progress-bar { background: linear-gradient(90deg, #ffc107, #fd7e14); border-radius:6px; }
    progress.low::-moz-progress-bar    { background: linear-gradient(90deg, #dc3545, #e74c3c); border-radius:6px; }

    .match-label {
      font-size: 12px;
      color: #888;
    }

    /* -------------------------------------------------- missing skills list -------------------------------------------------- */
    .skill-missing-list { list-style: none; }

    .skill-missing-list li {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 11px 0;
      border-bottom: 1px solid #f2f4f7;
      font-size: 14px;
    }

    .skill-missing-list li:last-child { border-bottom: none; }

    .skill-missing-list .skill-name {
      display: flex;
      align-items: center;
      gap: 9px;
      font-weight: 500;
      color: #333;
    }

    .skill-missing-list .skill-name i {
      color: #dc3545;
      font-size: 15px;
    }

    .learn-link {
      display: inline-flex;
      align-items: center;
      gap: 5px;
      color: #4a90e2;
      text-decoration: none;
      font-size: 13px;
      font-weight: 500;
      padding: 5px 12px;
      border: 1px solid #4a90e2;
      border-radius: 5px;
      transition: all .25s;
    }

    .learn-link:hover {
      background: #4a90e2;
      color: #fff;
    }

    .all-matched {
      text-align: center;
      padding: 22px 0;
      color: #155724;
      font-weight: 600;
      font-size: 15px;
    }

    .all-matched i { font-size: 32px; display:block; margin-bottom:8px; }

    /* -------------------------------------------------- sticky sidebar -------------------------------------------------- */
    .sidebar { position: sticky; top: 24px; }

    /* -------------------------------------------------- apply box -------------------------------------------------- */
    .apply-box {
      text-align: center;
    }

    .apply-box .posted-on {
      font-size: 12px;
      color: #999;
      margin-bottom: 18px;
    }

    .btn-apply {
      display: block;
      width: 100%;
      background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
      color: #fff;
      border: none;
      padding: 15px;
      border-radius: 7px;
      font-size: 16px;
      font-weight: 600;
      cursor: pointer;
      transition: transform .2s, box-shadow .2s;
      box-shadow: 0 3px 10px rgba(74,144,226,.35);
    }

    .btn-apply:hover {
      transform: translateY(-2px);
      box-shadow: 0 5px 16px rgba(74,144,226,.45);
    }

    .btn-apply i { margin-right: 6px; }

    /* contact row */
    .contact-row {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-top: 18px;
      padding-top: 18px;
      border-top: 1px solid #f0f0f0;
    }

    .contact-row i { color: #4a90e2; font-size: 18px; }

    .contact-row a {
      color: #4a90e2;
      text-decoration: none;
      font-size: 14px;
      font-weight: 500;
    }

    .contact-row a:hover { text-decoration: underline; }

    /* apply-link row (external portal) */
    .applylink-row {
      margin-top: 14px;
      text-align: center;
    }

    .applylink-row a {
      color: #666;
      font-size: 13px;
      text-decoration: none;
    }

    .applylink-row a:hover { color: #4a90e2; text-decoration: underline; }

    /* -------------------------------------------------- responsive -------------------------------------------------- */
    @media (max-width: 780px) {
      .page-body {
        grid-template-columns: 1fr;
        margin-top: 0;
      }

      .sidebar { order: -1; position: static; }

      .header { padding-bottom: 30px; }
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
<!-- ========== HEADER ========== -->
<div class="header">
  <div class="header-inner">
    <div class="breadcrumb">
      <a href="viewJobs">Job</a>
      <span>-</span>
      ${job.role}
    </div>
    <h1 class="header-title">${job.role}</h1>
    <p class="header-subtitle">${job.company} &nbsp; <i class="bi bi-geo-alt"></i> ${job.location}</p>
  </div>
</div>

<!-- ========== BODY ========== -->
<div class="page-body">

  <!-- ---- LEFT column ---- -->
  <div class="main-col">

    <!-- Quick-info meta bar -->
    <div class="card" style="padding-bottom:8px;">
      <div class="meta-row">
        <div class="meta-item">
          <i class="bi bi-briefcase"></i>
          <div>
            <span class="meta-label">Job Type</span>
            <span class="meta-value">${job.type}</span>
          </div>
        </div>
        <div class="meta-item">
          <i class="bi bi-geo-alt"></i>
          <div>
            <span class="meta-label">Location</span>
            <span class="meta-value">${job.location}</span>
          </div>
        </div>
        <div class="meta-item">
          <i class="bi bi-person-badge"></i>
          <div>
            <span class="meta-label">Experience</span>
            <span class="meta-value">${job.experience}</span>
          </div>
        </div>
        <div class="meta-item">
          <i class="bi bi-currency-rupee"></i>
          <div>
            <span class="meta-label">Salary</span>
            <span class="meta-value">${job.salary}</span>
          </div>
        </div>
        <div class="meta-item">
          <i class="bi bi-laptop"></i>
          <div>
            <span class="meta-label">Work Mode</span>
            <span class="meta-value">${job.workType}</span>
          </div>
        </div>
        <c:if test="${not empty job.duration}">
          <div class="meta-item">
            <i class="bi bi-clock"></i>
            <div>
              <span class="meta-label">Duration</span>
              <span class="meta-value">${job.duration}</span>
            </div>
          </div>
        </c:if>
      </div>

      <!-- tags row -->
      <div class="tag-row">
        <c:if test="${not empty job.type}">
          <c:choose>
            <c:when test="${job.type eq 'Internship'}"><span class="tag orange">${job.type}</span></c:when>
            <c:otherwise>                            <span class="tag green">${job.type}</span></c:otherwise>
          </c:choose>
        </c:if>
        <c:if test="${not empty job.workType}">
          <span class="tag">${job.workType}</span>
        </c:if>
        <c:if test="${not empty job.lastDate}">
          <span class="tag orange">Apply by: ${job.lastDate}</span>
        </c:if>
      </div>
    </div>

    <!-- Description -->
    <div class="card">
      <div class="card-title"><i class="bi bi-file-text"></i> Description</div>
      <p class="section-text">${job.description}</p>
    </div>

    <!-- Responsibilities (conditional) -->
    <c:if test="${not empty job.responsibilities}">
      <div class="card">
        <div class="card-title"><i class="bi bi-list-task"></i> Key Responsibilities</div>
        <p class="section-text">${job.responsibilities}</p>
      </div>
    </c:if>

    <!-- Skills Required -->
    <c:if test="${not empty job.skillsRequired}">
      <div class="card">
        <div class="card-title"><i class="bi bi-lightbulb"></i> Required Skills</div>
        <div class="tag-row" id="skillTagRow"></div>
        <input type="hidden" id="rawSkills" value="${job.skillsRequired}" />
      </div>
    </c:if>



    <!-- Attachment download (conditional) -->
    <c:if test="${not empty job.attachment}">
      <div class="card">
        <div class="card-title"><i class="bi bi-file-earmark-arrow-down"></i> Job Description File</div>
        <a href="${pageContext.request.contextPath}/downloadJD/${job.id}"
           style="display:inline-flex;align-items:center;gap:8px;color:#4a90e2;font-weight:600;text-decoration:none;font-size:15px;">
          <i class="bi bi-download"></i> Download JD
        </a>
      </div>
    </c:if>

  </div>

  <!-- ---- RIGHT sidebar ---- -->
  <aside class="sidebar">

    <!-- Profile Match card -->
    <div class="card">
      <div class="card-title"><i class="bi bi-bar-chart"></i> Profile Match</div>

      <div class="match-header">
        <span>Your match score</span>
        <!-- colour class picked server-side via c:choose -->
        <c:choose>
          <c:when   test="${profileMatchPercent >= 70}"><span class="match-percent high">${profileMatchPercent}%</span></c:when>
          <c:when   test="${profileMatchPercent >= 40}"><span class="match-percent medium">${profileMatchPercent}%</span></c:when>
          <c:otherwise>                                 <span class="match-percent low">${profileMatchPercent}%</span></c:otherwise>
        </c:choose>
      </div>

      <c:choose>
        <c:when   test="${profileMatchPercent >= 70}"><progress class="high"  value="${profileMatchPercent}" max="100"></progress></c:when>
        <c:when   test="${profileMatchPercent >= 40}"><progress class="medium" value="${profileMatchPercent}" max="100"></progress></c:when>
        <c:otherwise>                                 <progress class="low"   value="${profileMatchPercent}" max="100"></progress></c:otherwise>
      </c:choose>

      <p class="match-label">Based on your skills &amp; experience</p>
    </div>

    <!-- Missing Skills card -->
    <div class="card">
      <div class="card-title"><i class="bi bi-exclamation-triangle"></i> Missing Skills</div>

      <c:choose>
        <c:when test="${empty missingSkillResources}">
          <div class="all-matched">
            <i class="bi bi-check-circle-fill" style="color:#28a745;"></i>
            All required skills matched!
          </div>
        </c:when>
        <c:otherwise>
          <ul class="skill-missing-list">
            <c:forEach items="${missingSkillResources.entrySet()}" var="entry">
              <li>
                <span class="skill-name">
                  <i class="bi bi-x-circle-fill"></i>
                  ${entry.key}
                </span>
                <a href="${entry.value}" target="_blank" class="learn-link">
                  <i class="bi bi-box-arrow-up-right"></i> Learn
                </a>
              </li>
            </c:forEach>
          </ul>
        </c:otherwise>
      </c:choose>
    </div>

    <!-- Apply box -->
    <div class="card apply-box">
      <c:if test="${not empty job.postedDate}">
        <p class="posted-on">
          <i class="bi bi-clock"></i>
          Posted on: <fmt:formatDate value="${job.postedDate}" pattern="dd MMM yyyy" />
        </p>
      </c:if>

      <form action="applyJob" method="post">
        <input type="hidden" name="jobId" value="${job.id}">
        <button type="submit" class="btn-apply">
          <i class="bi bi-send"></i> Apply Now
        </button>
      </form>

      <c:if test="${not empty job.contactEmail}">
        <div class="contact-row">
          <i class="bi bi-envelope"></i>
          <a href="mailto:${job.contactEmail}">${job.contactEmail}</a>
        </div>
      </c:if>

      <c:if test="${not empty job.applyLink}">
        <div class="applylink-row">
          <a href="${job.applyLink}" target="_blank">
            <i class="bi bi-box-arrow-up-right"></i> Apply on company portal
          </a>
        </div>
      </c:if>
    </div>

  </aside>

</div><!-- end page-body -->


<script>
  // Split the comma-separated skills string into individual tags.
  // Uses plain concatenation — zero template literals — so JSP EL stays happy.
  (function() {
    var raw    = document.getElementById('rawSkills');
    var target = document.getElementById('skillTagRow');
    if (!raw || !target) return;

    var skills = raw.value.split(',');
    for (var i = 0; i < skills.length; i++) {
      var name = skills[i].trim();
      if (!name) continue;
      var span = document.createElement('span');
      span.className = 'tag';
      span.textContent = name;
      target.appendChild(span);
    }
  })();
</script>
</body>
</html>
