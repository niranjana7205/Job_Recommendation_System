<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>My Applications</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="icon" href="favicon.ico"><link href="assets/css/nav.css" rel="stylesheet">

  <style>
    /* ─── reset ─── */
    * { margin:0; padding:0; box-sizing:border-box; }

    body {
      font-family: 'Inter', Arial, sans-serif;
      background: #f2f4f7;
      color: #333;
      min-height: 100vh;
    }

    /* ─── header ─── */
    .header {
      background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
      padding: 34px 0 48px;
      box-shadow: 0 2px 8px rgba(0,0,0,.12);
      padding-top: 150px;
    }

    .header-inner {
      max-width: 1050px;
      margin: 0 auto;
      padding: 0 22px;
      display: flex;
      justify-content: space-between;
      align-items: flex-end;
      flex-wrap: wrap;
      gap: 14px;
    }

    .header h1 {
      color: #fff;
      font-size: 27px;
      font-weight: 600;
    }

    .header p {
      color: rgba(255,255,255,.82);
      font-size: 14px;
      margin-top: 5px;
    }

    /* summary pills in header */
    .summary-pills {
      display: flex;
      gap: 10px;
      flex-wrap: wrap;
    }

    .pill {
      background: rgba(255,255,255,.15);
      backdrop-filter: blur(4px);
      color: #fff;
      padding: 7px 15px;
      border-radius: 20px;
      font-size: 13px;
      font-weight: 500;
      display: flex;
      align-items: center;
      gap: 6px;
    }

    .pill .dot {
      width: 9px;
      height: 9px;
      border-radius: 50%;
      display: inline-block;
    }

    .dot-blue     { background: #74b9ff; }
    .dot-orange   { background: #ffeaa7; }
    .dot-green    { background: #55efc4; }
    .dot-red      { background: #fd79a8; }
    .dot-dkgreen  { background: #00b894; }

    /* ─── page wrapper ─── */
    .page-body {
      max-width: 1050px;
      margin: -24px auto 40px;
      padding: 0 22px;
    }

    /* ─── filter / sort bar ─── */
    .toolbar {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,.07);
      border: 1px solid #e4e7ec;
      padding: 14px 20px;
      margin-bottom: 18px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 12px;
    }

    .toolbar-left {
      display: flex;
      align-items: center;
      gap: 12px;
    }

    .toolbar-left span {
      font-size: 15px;
      font-weight: 600;
      color: #1a1a1a;
    }

    .filter-select {
      padding: 8px 34px 8px 12px;
      border: 1px solid #d0d5dd;
      border-radius: 6px;
      font-size: 13px;
      font-family: inherit;
      cursor: pointer;
      appearance: none;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='11' height='11' viewBox='0 0 12 12'%3E%3Cpath fill='%23555' d='M6 9L1 4h10z'/%3E%3C/svg%3E");
      background-repeat: no-repeat;
      background-position: right 11px center;
      background-color: #fff;
    }

    .filter-select:focus { outline:none; border-color:#4a90e2; }

    /* ─── empty state ─── */
    .empty-state {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,.07);
      border: 1px solid #e4e7ec;
      padding: 70px 20px;
      text-align: center;
    }

    .empty-state i {
      font-size: 58px;
      color: #d0d5dd;
      margin-bottom: 18px;
    }

    .empty-state h3 {
      font-size: 19px;
      color: #333;
      margin-bottom: 8px;
    }

    .empty-state p {
      color: #888;
      font-size: 14px;
      max-width: 380px;
      margin: 0 auto;
    }

    .empty-state a {
      display: inline-block;
      margin-top: 20px;
      color: #fff;
      background: linear-gradient(135deg, #4a90e2, #357abd);
      padding: 10px 28px;
      border-radius: 6px;
      text-decoration: none;
      font-weight: 600;
      font-size: 14px;
    }

    .empty-state a:hover { opacity: .88; }

    /* ─── application card ─── */
    .app-card {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,.07);
      border: 1px solid #e4e7ec;
      margin-bottom: 16px;
      overflow: hidden;
      transition: box-shadow .25s;
    }

    .app-card:hover {
      box-shadow: 0 4px 16px rgba(0,0,0,.11);
    }

    /* left colour accent strip driven by status */
    .app-card.status-applied        { border-left: 5px solid #4a90e2; }
    .app-card.status-under_review   { border-left: 5px solid #f39c12; }
    .app-card.status-shortlisted    { border-left: 5px solid #27ae60; }
    .app-card.status-rejected       { border-left: 5px solid #e74c3c; }
    .app-card.status-selected       { border-left: 5px solid #00b894; }

    /* card top row */
    .card-top {
      padding: 20px 22px 14px;
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      flex-wrap: wrap;
      gap: 12px;
    }

    .card-top-left h3 {
      font-size: 17px;
      font-weight: 600;
      color: #1a1a1a;
      margin-bottom: 4px;
    }

    .card-top-left .company {
      font-size: 14px;
      color: #666;
    }

    /* status badge */
    .status-badge {
      display: inline-flex;
      align-items: center;
      gap: 7px;
      padding: 6px 14px;
      border-radius: 20px;
      font-size: 13px;
      font-weight: 600;
    }

    .status-badge .badge-dot {
      width: 8px; height: 8px;
      border-radius: 50%;
    }

    .badge-applied        { background:#eaf4ff; color:#2980b9; }
    .badge-applied .badge-dot        { background:#2980b9; }

    .badge-under_review   { background:#fef5e7; color:#e67e22; }
    .badge-under_review .badge-dot   { background:#e67e22; }

    .badge-shortlisted    { background:#eafaf1; color:#27ae60; }
    .badge-shortlisted .badge-dot    { background:#27ae60; }

    .badge-rejected       { background:#fdedec; color:#e74c3c; }
    .badge-rejected .badge-dot       { background:#e74c3c; }

    .badge-selected       { background:#e8f8f5; color:#00b894; }
    .badge-selected .badge-dot       { background:#00b894; }

    /* meta row inside card */
    .card-meta {
      padding: 0 22px 16px;
      display: flex;
      flex-wrap: wrap;
      gap: 22px;
    }

    .meta-item {
      display: flex;
      align-items: center;
      gap: 7px;
      font-size: 13px;
      color: #666;
    }

    .meta-item i {
      color: #4a90e2;
      font-size: 15px;
    }

    /* ─── stepper / timeline ─── */
    .stepper-wrap {
      padding: 16px 22px 20px;
      border-top: 1px solid #f0f1f3;
    }

    .stepper {
      display: flex;
      align-items: center;
      justify-content: space-between;
      position: relative;
    }

    /* background connecting line */
    .stepper::before {
      content: '';
      position: absolute;
      top: 16px;                        /* vertically centre on the circles */
      left: 0; right: 0;
      height: 3px;
      background: #e4e7ec;
      z-index: 0;
    }

    .step {
      position: relative;
      z-index: 1;
      display: flex;
      flex-direction: column;
      align-items: center;
      flex: 1;
    }

    .step-circle {
      width: 32px;
      height: 32px;
      border-radius: 50%;
      background: #e4e7ec;
      border: 3px solid #fff;
      box-shadow: 0 0 0 3px #e4e7ec;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 14px;
      color: #fff;
      transition: all .3s;
    }

    .step-label {
      margin-top: 8px;
      font-size: 11px;
      font-weight: 500;
      color: #999;
      text-align: center;
      white-space: nowrap;
    }

    /* filled states */
    .step.done .step-circle {
      background: #4a90e2;
      box-shadow: 0 0 0 3px rgba(74,144,226,.25);
    }

    .step.done .step-label { color: #4a90e2; font-weight: 600; }

    /* current (active) state */
    .step.current .step-circle {
      background: #4a90e2;
      box-shadow: 0 0 0 4px rgba(74,144,226,.3);
      transform: scale(1.15);
    }

    .step.current .step-label { color: #4a90e2; font-weight: 700; }

    /* rejected overrides current circle to red */
    .step.current.rejected .step-circle {
      background: #e74c3c;
      box-shadow: 0 0 0 4px rgba(231,76,60,.3);
    }

    .step.current.rejected .step-label { color: #e74c3c; }

    /* filled line up to current step */
    .step.done::before,
    .step.current::before {
      content: '';
      position: absolute;
      top: 16px;
      right: -50%;                       /* stretch to next step */
      height: 3px;
      background: #4a90e2;
      z-index: 0;
      width: 100%;
    }

    .step:last-child::before { display: none; }   /* no line after last */

    /* ─── responsive ─── */
    @media (max-width: 600px) {
      .header-inner { flex-direction: column; align-items: flex-start; }
      .summary-pills { display: none; }                /* hide pills on tiny screens */

      .stepper { gap: 4px; }
      .step-label { font-size: 10px; }
      .step-circle { width: 26px; height: 26px; font-size: 12px; }
      .stepper::before { top: 13px; }
      .step.done::before,
      .step.current::before { top: 13px; }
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
                     <li><a href="${pageContext.request.contextPath}/viewJobs" class="xl ">Job Details</a></li>
                     <li><a href="${pageContext.request.contextPath}/ApplicationStatus" class="xl mk">Application Status</a></li>
                     <li><a href="${pageContext.request.contextPath}/User_Chat_Requests" class="xl">Chat</a></li>
                     <li><a href="${pageContext.request.contextPath}/" class="xl">Logout</a></li>
        </ul>
      </nav>
    </div>
  </div>
</header>

    <!-- ===== Header End ===== -->

<!-- ═══════ HEADER ═══════ -->
<div class="header">
  <div class="header-inner">
    <div>
      <h1><i class="bi bi-briefcase-check"></i> My Applications</h1>
      <p>Track every job you have applied for</p>
    </div>

    <!-- quick-summary pills (counts driven by JSTL) -->
    <c:if test="${not empty appliedJobs}">
      <div class="summary-pills">
        <c:set var="appliedCount"      value="0" />
        <c:set var="reviewCount"       value="0" />
        <c:set var="shortCount"        value="0" />
        <c:set var="rejectedCount"     value="0" />
        <c:set var="selectedCount"     value="0" />

        <c:forEach items="${appliedJobs}" var="job">
          <c:if test="${job.applicationStatus == 'APPLIED'}">         <c:set var="appliedCount"  value="${appliedCount + 1}" /></c:if>
          <c:if test="${job.applicationStatus == 'UNDER_REVIEW'}">    <c:set var="reviewCount"   value="${reviewCount + 1}" /></c:if>
          <c:if test="${job.applicationStatus == 'SHORTLISTED'}">     <c:set var="shortCount"    value="${shortCount + 1}" /></c:if>
          <c:if test="${job.applicationStatus == 'REJECTED'}">        <c:set var="rejectedCount" value="${rejectedCount + 1}" /></c:if>
          <c:if test="${job.applicationStatus == 'SELECTED'}">        <c:set var="selectedCount" value="${selectedCount + 1}" /></c:if>
        </c:forEach>

        <c:if test="${appliedCount  > 0}"><div class="pill"><span class="dot dot-blue"></span>Applied: ${appliedCount}</div></c:if>
        <c:if test="${reviewCount   > 0}"><div class="pill"><span class="dot dot-orange"></span>Review: ${reviewCount}</div></c:if>
        <c:if test="${shortCount    > 0}"><div class="pill"><span class="dot dot-green"></span>Short: ${shortCount}</div></c:if>
        <c:if test="${rejectedCount > 0}"><div class="pill"><span class="dot dot-red"></span>Rejected: ${rejectedCount}</div></c:if>
        <c:if test="${selectedCount > 0}"><div class="pill"><span class="dot dot-dkgreen"></span>Selected: ${selectedCount}</div></c:if>
      </div>
    </c:if>
  </div>
</div>

<!-- ═══════ PAGE BODY ═══════ -->
<div class="page-body">

  <!-- toolbar -->
  <c:if test="${not empty appliedJobs}">
    <div class="toolbar">
      <div class="toolbar-left">
        <span>Showing ${appliedJobs.size()} application<c:if test="${appliedJobs.size() > 1}">s</c:if></span>
      </div>
      <div>
        <select class="filter-select" id="statusFilter" onchange="filterCards()">
          <option value="ALL">All Statuses</option>
          <option value="APPLIED">Application Sent</option>
          <option value="UNDER_REVIEW">Under Review</option>
          <option value="SHORTLISTED">Shortlisted</option>
          <option value="REJECTED">Rejected</option>
          <option value="SELECTED">Selected</option>
        </select>
      </div>
    </div>
  </c:if>

  <!-- ─── empty state ─── -->
  <c:if test="${empty appliedJobs}">
    <div class="empty-state">
      <i class="bi bi-briefcase"></i>
      <h3>No applications yet</h3>
      <p>You haven't applied for any jobs. Start exploring and apply to roles that match your skills.</p>
      <a href="viewJobs">Browse Jobs</a>
    </div>
  </c:if>

  <!-- ─── application cards ─── -->
  <c:if test="${not empty appliedJobs}">
    <c:forEach items="${appliedJobs}" var="job">

      <!--
        data-status is used by the client-side filter.
        The class on .app-card drives the left colour strip.
        Both use the raw enum string lowercased.
      -->
      <c:choose>
        <c:when test="${job.applicationStatus == 'APPLIED'}">        <c:set var="statusClass" value="applied" /></c:when>
        <c:when test="${job.applicationStatus == 'UNDER_REVIEW'}">   <c:set var="statusClass" value="under_review" /></c:when>
        <c:when test="${job.applicationStatus == 'SHORTLISTED'}">    <c:set var="statusClass" value="shortlisted" /></c:when>
        <c:when test="${job.applicationStatus == 'REJECTED'}">       <c:set var="statusClass" value="rejected" /></c:when>
        <c:when test="${job.applicationStatus == 'SELECTED'}">       <c:set var="statusClass" value="selected" /></c:when>
      </c:choose>
      <div class="app-card status-${statusClass}"
           data-status="${job.applicationStatus}">

        <!-- top row: title + badge -->
        <div class="card-top">
          <div class="card-top-left">
            <h3>${job.job.role}</h3>
            <span class="company">${job.companyName}</span>
          </div>

          <!-- status badge — class chosen by c:choose so no JS needed -->
          <c:choose>
            <c:when test="${job.applicationStatus == 'APPLIED'}">
              <span class="status-badge badge-applied"><span class="badge-dot"></span>Application Sent</span>
            </c:when>
            <c:when test="${job.applicationStatus == 'UNDER_REVIEW'}">
              <span class="status-badge badge-under_review"><span class="badge-dot"></span>Under Review</span>
            </c:when>
            <c:when test="${job.applicationStatus == 'SHORTLISTED'}">
              <span class="status-badge badge-shortlisted"><span class="badge-dot"></span>Shortlisted</span>
            </c:when>
            <c:when test="${job.applicationStatus == 'REJECTED'}">
              <span class="status-badge badge-rejected"><span class="badge-dot"></span>Rejected</span>
            </c:when>
            <c:when test="${job.applicationStatus == 'SELECTED'}">
              <span class="status-badge badge-selected"><span class="badge-dot"></span>Selected</span>
            </c:when>
          </c:choose>
        </div>

        <!-- meta row -->
        <div class="card-meta">
          <div class="meta-item">
            <i class="bi bi-geo-alt"></i>
            <span>${job.job.location}</span>
          </div>
          <div class="meta-item">
            <i class="bi bi-calendar3"></i>
            <span>Applied: <fmt:formatDate value="${job.appliedDate}" pattern="dd MMM yyyy" /></span>
          </div>
        </div>

        <div class="stepper-wrap">
          <div class="stepper">

            <!-- step 1 – APPLIED (always at least "done") -->
            <c:choose>
              <c:when  test="${job.applicationStatus == 'APPLIED'}"><c:set var="s1" value="step current" /></c:when>
              <c:otherwise><c:set var="s1" value="step done" /></c:otherwise>
            </c:choose>
            <div class="${s1}">
              <div class="step-circle"><i class="bi bi-check-lg"></i></div>
              <span class="step-label">Applied</span>
            </div>

            <!-- step 2 – UNDER REVIEW -->
            <c:choose>
              <c:when  test="${job.applicationStatus == 'APPLIED'}"><c:set var="s2" value="step" /></c:when>
              <c:when  test="${job.applicationStatus == 'UNDER_REVIEW'}"><c:set var="s2" value="step current" /></c:when>
              <c:otherwise><c:set var="s2" value="step done" /></c:otherwise>
            </c:choose>
            <div class="${s2}">
              <div class="step-circle"><i class="bi bi-eye"></i></div>
              <span class="step-label">Under Review</span>
            </div>

            <!-- step 3 – SHORTLISTED  (REJECTED also lands here, in red) -->
            <c:choose>
              <c:when  test="${job.applicationStatus == 'APPLIED' || job.applicationStatus == 'UNDER_REVIEW'}"><c:set var="s3" value="step" /></c:when>
              <c:when  test="${job.applicationStatus == 'SHORTLISTED'}"><c:set var="s3" value="step current" /></c:when>
              <c:when  test="${job.applicationStatus == 'REJECTED'}"><c:set var="s3" value="step current rejected" /></c:when>
              <c:otherwise><c:set var="s3" value="step done" /></c:otherwise>
            </c:choose>
            <div class="${s3}">
              <div class="step-circle">
                <c:choose>
                  <c:when  test="${job.applicationStatus == 'REJECTED'}"><i class="bi bi-x-lg"></i></c:when>
                  <c:otherwise><i class="bi bi-check-lg"></i></c:otherwise>
                </c:choose>
              </div>
              <span class="step-label">
                <c:choose>
                  <c:when  test="${job.applicationStatus == 'REJECTED'}">Rejected</c:when>
                  <c:otherwise>Shortlisted</c:otherwise>
                </c:choose>
              </span>
            </div>

            <!-- step 4 – SELECTED -->
            <c:choose>
              <c:when  test="${job.applicationStatus == 'SELECTED'}"><c:set var="s4" value="step current" /></c:when>
              <c:otherwise><c:set var="s4" value="step" /></c:otherwise>
            </c:choose>
            <div class="${s4}">
              <div class="step-circle"><i class="bi bi-trophy"></i></div>
              <span class="step-label">Selected</span>
            </div>

          </div>
        </div>

      </div><!-- end .app-card -->
    </c:forEach>
  </c:if>

</div><!-- end .page-body -->

<!-- ═══════ FILTER SCRIPT (zero template literals) ═══════ -->
<script>
  function filterCards() {
    var chosen = document.getElementById('statusFilter').value;
    var cards  = document.querySelectorAll('.app-card');

    for (var i = 0; i < cards.length; i++) {
      var cardStatus = cards[i].getAttribute('data-status');
      if (chosen === 'ALL' || cardStatus === chosen) {
        cards[i].style.display = 'block';
      } else {
        cards[i].style.display = 'none';
      }
    }
  }
</script>

</body>
</html>
