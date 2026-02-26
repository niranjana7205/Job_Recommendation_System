<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Applicants – Company Dashboard</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link href="assets/css/nav.css" rel="stylesheet">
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
      padding: 32px 0 46px;
      box-shadow: 0 2px 8px rgba(0,0,0,.12);
      padding-top: 150px;
    }

    .header-inner {
      max-width: 1100px;
      margin: 0 auto;
      padding: 0 22px;
      display: flex;
      justify-content: space-between;
      align-items: flex-end;
      flex-wrap: wrap;
      gap: 16px;
    }

    .header h1 {
      color: #fff;
      font-size: 26px;
      font-weight: 600;
    }

    .header p {
      color: rgba(255,255,255,.82);
      font-size: 14px;
      margin-top: 5px;
    }

    /* summary pills */
    .pills { display:flex; gap:10px; flex-wrap:wrap; }

    .pill {
      background: rgba(255,255,255,.15);
      color: #fff;
      padding: 7px 15px;
      border-radius: 20px;
      font-size: 13px;
      font-weight: 500;
      display: flex;
      align-items: center;
      gap: 6px;
    }

    .pill .dot { width:9px; height:9px; border-radius:50%; display:inline-block; }
    .dot-blue    { background:#74b9ff; }
    .dot-orange  { background:#ffeaa7; }
    .dot-green   { background:#55efc4; }
    .dot-red     { background:#fd79a8; }
    .dot-dkgreen { background:#00b894; }

    /* ─── page wrapper ─── */
    .page-body {
      max-width: 1100px;
      margin: -24px auto 40px;
      padding: 0 22px;
    }

    /* ─── toolbar (search + filters + count) ─── */
    .toolbar {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,.07);
      border: 1px solid #e4e7ec;
      padding: 16px 20px;
      margin-bottom: 18px;
      display: flex;
      align-items: center;
      flex-wrap: wrap;
      gap: 14px;
    }

    .search-box {
      display: flex;
      align-items: center;
      gap: 9px;
      padding: 9px 14px;
      border: 1px solid #d0d5dd;
      border-radius: 6px;
      background: #f9fafb;
      flex: 1;
      min-width: 200px;
      max-width: 320px;
    }

    .search-box i { color:#999; font-size:16px; }

    .search-box input {
      border: none;
      outline: none;
      background: transparent;
      font-size: 14px;
      font-family: inherit;
      width: 100%;
    }

    .filter-select {
      padding: 9px 34px 9px 12px;
      border: 1px solid #d0d5dd;
      border-radius: 6px;
      font-size: 13px;
      font-family: inherit;
      cursor: pointer;
      appearance: none;
      background-color: #fff;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='11' height='11' viewBox='0 0 12 12'%3E%3Cpath fill='%23555' d='M6 9L1 4h10z'/%3E%3C/svg%3E");
      background-repeat: no-repeat;
      background-position: right 11px center;
    }

    .filter-select:focus { outline:none; border-color:#4a90e2; }

    .toolbar-count {
      margin-left: auto;
      font-size: 14px;
      color: #666;
      font-weight: 500;
    }

    /* ─── empty state ─── */
    .empty-state {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,.07);
      border: 1px solid #e4e7ec;
      padding: 70px 20px;
      text-align: center;
    }

    .empty-state i { font-size:56px; color:#d0d5dd; margin-bottom:16px; }
    .empty-state h3 { font-size:19px; color:#333; margin-bottom:8px; }
    .empty-state p { color:#888; font-size:14px; max-width:380px; margin:0 auto; }

    /* ─── applicant card ─── */
    .app-card {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,.07);
      border: 1px solid #e4e7ec;
      margin-bottom: 14px;
      overflow: hidden;
      transition: box-shadow .25s;
    }

    .app-card:hover { box-shadow: 0 4px 16px rgba(0,0,0,.11); }

    /* left colour strip */
    .app-card.s-applied      { border-left: 5px solid #4a90e2; }
    .app-card.s-under_review { border-left: 5px solid #f39c12; }
    .app-card.s-shortlisted  { border-left: 5px solid #27ae60; }
    .app-card.s-rejected     { border-left: 5px solid #e74c3c; }
    .app-card.s-selected     { border-left: 5px solid #00b894; }

    /* ─── card layout: two-column grid ─── */
    .card-body {
      display: grid;
      grid-template-columns: 1fr auto;
      gap: 18px;
      padding: 20px 22px;
      align-items: start;
    }

    /* ─── left side ─── */
    .card-left h3 {
      font-size: 17px;
      font-weight: 600;
      color: #1a1a1a;
      margin-bottom: 6px;
    }

    .card-left .role-tag {
      display: inline-flex;
      align-items: center;
      gap: 5px;
      background: #e8f2ff;
      color: #4a90e2;
      padding: 4px 12px;
      border-radius: 14px;
      font-size: 13px;
      font-weight: 500;
      margin-bottom: 14px;
    }

    .card-left .role-tag i { font-size: 14px; }

    /* contact / meta row */
    .meta-row {
      display: flex;
      flex-wrap: wrap;
      gap: 18px;
    }

    .meta-item {
      display: flex;
      align-items: center;
      gap: 7px;
      font-size: 13px;
      color: #666;
    }

    .meta-item i { color:#4a90e2; font-size:15px; min-width:16px; text-align:center; }

    /* ─── right side (badge + actions) ─── */
    .card-right {
      display: flex;
      flex-direction: column;
      align-items: flex-end;
      gap: 12px;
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

    .status-badge .badge-dot { width:8px; height:8px; border-radius:50%; }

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

    /* ─── action row (resume link + status form) ─── */
    .action-row {
      display: flex;
      align-items: center;
      gap: 10px;
      flex-wrap: wrap;
      justify-content: flex-end;
    }

    .btn-resume {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      color: #4a90e2;
      text-decoration: none;
      font-size: 13px;
      font-weight: 500;
      padding: 7px 14px;
      border: 1px solid #4a90e2;
      border-radius: 6px;
      transition: all .25s;
    }

    .btn-resume:hover { background:#4a90e2; color:#fff; }

    /* inline status update form */
    .status-form {
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .status-form select {
      padding: 7px 30px 7px 10px;
      border: 1px solid #d0d5dd;
      border-radius: 6px;
      font-size: 13px;
      font-family: inherit;
      cursor: pointer;
      appearance: none;
      background-color: #fff;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='11' height='11' viewBox='0 0 12 12'%3E%3Cpath fill='%23555' d='M6 9L1 4h10z'/%3E%3C/svg%3E");
      background-repeat: no-repeat;
      background-position: right 10px center;
    }

    .status-form select:focus { outline:none; border-color:#4a90e2; }

    .btn-update {
      background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
      color: #fff;
      border: none;
      padding: 7px 16px;
      border-radius: 6px;
      font-size: 13px;
      font-weight: 600;
      cursor: pointer;
      font-family: inherit;
      transition: transform .2s, box-shadow .2s;
    }

    .btn-update:hover {
      transform: translateY(-1px);
      box-shadow: 0 3px 8px rgba(74,144,226,.35);
    }

    /* ─── card footer (applied date) ─── */
    .card-footer {
      padding: 10px 22px 14px;
      border-top: 1px solid #f0f1f3;
      font-size: 12px;
      color: #999;
      display: flex;
      align-items: center;
      gap: 6px;
    }

    .card-footer i { font-size:14px; color:#aaa; }

    /* ─── responsive ─── */
    @media (max-width: 700px) {
      .header-inner { flex-direction:column; align-items:flex-start; }
      .pills { display:none; }

      .card-body { grid-template-columns: 1fr; }
      .card-right { align-items: flex-start; }
      .action-row { justify-content: flex-start; }
    }
    .wo\/4 {
                    width: 50%;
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

                    <li><a href="${pageContext.request.contextPath}/CompanyHome" class="xl ">Home</a></li>
                    <li><a href="${pageContext.request.contextPath}/UploadJob" class="xl">Upload Job</a></li>
                    <li><a href="${pageContext.request.contextPath}/companyApplicants" class="xl mk">User Details</a></li>
                    <li><a href="${pageContext.request.contextPath}/shortlistedApplicants" class="xl">Shortlist</a></li>
                    <li><a href="${pageContext.request.contextPath}/Company_Chat_Requests" class="xl">Chat</a></li>
                    <li><a href="${pageContext.request.contextPath}/" class="xl">Logout</a></li>

        </ul>
      </nav>
    </div>
  </div>
</header>

<!-- ═══════ HEADER ═══════ -->
<div class="header">
  <div class="header-inner">
    <div>
      <h1><i class="bi bi-people"></i> Applicants</h1>
      <p>Manage and track every candidate who applied to your postings</p>
    </div>

    <!-- live summary pills – counted in JSTL, zero JS -->
    <c:if test="${not empty applicants}">
      <c:set var="cApplied"  value="0" />
      <c:set var="cReview"   value="0" />
      <c:set var="cShort"    value="0" />
      <c:set var="cReject"   value="0" />
      <c:set var="cSelect"   value="0" />
      <c:forEach items="${applicants}" var="app">
        <c:if test="${app.applicationStatus == 'APPLIED'}">      <c:set var="cApplied" value="${cApplied  + 1}" /></c:if>
        <c:if test="${app.applicationStatus == 'UNDER_REVIEW'}"> <c:set var="cReview"  value="${cReview   + 1}" /></c:if>
        <c:if test="${app.applicationStatus == 'SHORTLISTED'}">  <c:set var="cShort"   value="${cShort    + 1}" /></c:if>
        <c:if test="${app.applicationStatus == 'REJECTED'}">     <c:set var="cReject"  value="${cReject   + 1}" /></c:if>
        <c:if test="${app.applicationStatus == 'SELECTED'}">     <c:set var="cSelect"  value="${cSelect   + 1}" /></c:if>
      </c:forEach>

      <div class="pills">
        <c:if test="${cApplied > 0}"><div class="pill"><span class="dot dot-blue"></span>Applied: ${cApplied}</div></c:if>
        <c:if test="${cReview  > 0}"><div class="pill"><span class="dot dot-orange"></span>Review: ${cReview}</div></c:if>
        <c:if test="${cShort   > 0}"><div class="pill"><span class="dot dot-green"></span>Shortlisted: ${cShort}</div></c:if>
        <c:if test="${cReject  > 0}"><div class="pill"><span class="dot dot-red"></span>Rejected: ${cReject}</div></c:if>
        <c:if test="${cSelect  > 0}"><div class="pill"><span class="dot dot-dkgreen"></span>Selected: ${cSelect}</div></c:if>
      </div>
    </c:if>
  </div>
</div>

<!-- ═══════ PAGE BODY ═══════ -->
<div class="page-body">

  <!-- ─── empty state ─── -->
  <c:if test="${empty applicants}">
    <div class="empty-state">
      <i class="bi bi-person-plus"></i>
      <h3>No applicants yet</h3>
      <p>Once candidates apply to your job postings they will appear here.</p>
    </div>
  </c:if>

  <!-- ─── toolbar + cards ─── -->
  <c:if test="${not empty applicants}">

    <div class="toolbar">
      <div class="search-box">
        <i class="bi bi-search"></i>
        <input type="text" id="searchInput" placeholder="Search by name, email, or role" oninput="filterCards()">
      </div>
      <select class="filter-select" id="statusFilter" onchange="filterCards()">
        <option value="ALL">All Statuses</option>
        <option value="APPLIED">Applied</option>
        <option value="UNDER_REVIEW">Under Review</option>
        <option value="SHORTLISTED">Shortlisted</option>
        <option value="REJECTED">Rejected</option>
        <option value="SELECTED">Selected</option>
      </select>
      <span class="toolbar-count" id="visibleCount">Showing ${applicants.size()} applicant<c:if test="${applicants.size() > 1}">s</c:if></span>
    </div>

    <!-- one card per applicant -->
    <c:forEach items="${applicants}" var="app">

      <!-- compute left-strip class and badge class via c:set (no comments inside c:choose) -->
      <c:choose>
        <c:when  test="${app.applicationStatus == 'APPLIED'}">      <c:set var="stripClass" value="s-applied" />      <c:set var="badgeClass" value="badge-applied" />      <c:set var="badgeLabel" value="Applied" /></c:when>
        <c:when  test="${app.applicationStatus == 'UNDER_REVIEW'}"> <c:set var="stripClass" value="s-under_review" /> <c:set var="badgeClass" value="badge-under_review" /> <c:set var="badgeLabel" value="Under Review" /></c:when>
        <c:when  test="${app.applicationStatus == 'SHORTLISTED'}">  <c:set var="stripClass" value="s-shortlisted" />  <c:set var="badgeClass" value="badge-shortlisted" />  <c:set var="badgeLabel" value="Shortlisted" /></c:when>
        <c:when  test="${app.applicationStatus == 'REJECTED'}">     <c:set var="stripClass" value="s-rejected" />     <c:set var="badgeClass" value="badge-rejected" />     <c:set var="badgeLabel" value="Rejected" /></c:when>
        <c:when  test="${app.applicationStatus == 'SELECTED'}">     <c:set var="stripClass" value="s-selected" />     <c:set var="badgeClass" value="badge-selected" />     <c:set var="badgeLabel" value="Selected" /></c:when>
      </c:choose>

      <div class="app-card ${stripClass}"
           data-status="${app.applicationStatus}"
           data-searchable="${app.userName} ${app.userEmail} ${app.job.role}">

        <div class="card-body">

          <!-- LEFT -->
          <div class="card-left">
            <h3>${app.userName}</h3>

            <div class="role-tag">
              <i class="bi bi-briefcase"></i>
              ${app.job.role}
            </div>

            <div class="meta-row">
              <div class="meta-item">
                <i class="bi bi-envelope"></i>
                <span>${app.userEmail}</span>
              </div>
              <div class="meta-item">
                <i class="bi bi-telephone"></i>
                <span>${app.userMobile}</span>
              </div>
              <div class="meta-item">
                <i class="bi bi-currency-rupee"></i>
                <span>Expected: ${app.desiredSalary}</span>
              </div>
            </div>
          </div>

          <!-- RIGHT -->
          <div class="card-right">
            <span class="status-badge ${badgeClass}">
              <span class="badge-dot"></span>
              ${badgeLabel}
            </span>

            <div class="action-row">
              <!-- resume download -->
              <a href="downloadResume?appliedJobId=${app.id}" class="btn-resume">
                <i class="bi bi-file-earmark-arrow-down"></i> Resume
              </a>

              <!-- status update form – select pre-set to current value via 'selected' attribute -->
              <form action="updateApplicationStatus" method="post" class="status-form">
                <input type="hidden" name="appliedJobId" value="${app.id}">
                <select name="status">
                  <option value="APPLIED"      <c:if test="${app.applicationStatus == 'APPLIED'}">      selected</c:if> >Applied</option>
                  <option value="UNDER_REVIEW" <c:if test="${app.applicationStatus == 'UNDER_REVIEW'}"> selected</c:if> >Under Review</option>
                  <option value="SHORTLISTED"  <c:if test="${app.applicationStatus == 'SHORTLISTED'}">  selected</c:if> >Shortlisted</option>
                  <option value="REJECTED"     <c:if test="${app.applicationStatus == 'REJECTED'}">     selected</c:if> >Rejected</option>
                  <option value="SELECTED"     <c:if test="${app.applicationStatus == 'SELECTED'}">     selected</c:if> >Selected</option>
                </select>
                <button type="submit" class="btn-update">Update</button>
              </form>
            </div>
          </div>

        </div><!-- end card-body -->

        <!-- footer – applied date -->
        <div class="card-footer">
          <i class="bi bi-calendar3"></i>
          Applied on <fmt:formatDate value="${app.appliedDate}" pattern="dd MMMM yyyy" />
        </div>

      </div><!-- end app-card -->
    </c:forEach>
  </c:if>

</div><!-- end page-body -->

<!-- ═══════ FILTER / SEARCH (zero template literals) ═══════ -->
<script>
  function filterCards() {
    var keyword = document.getElementById('searchInput').value.toLowerCase();
    var status  = document.getElementById('statusFilter').value;
    var cards   = document.querySelectorAll('.app-card');
    var visible = 0;

    for (var i = 0; i < cards.length; i++) {
      var cardStatus     = cards[i].getAttribute('data-status');
      var cardSearchText = cards[i].getAttribute('data-searchable').toLowerCase();

      var statusMatch  = (status === 'ALL') || (cardStatus === status);
      var searchMatch  = (keyword === '') || (cardSearchText.indexOf(keyword) !== -1);

      if (statusMatch && searchMatch) {
        cards[i].style.display = 'block';
        visible++;
      } else {
        cards[i].style.display = 'none';
      }
    }

    // update the live count label
    var label = 'Showing ' + visible + ' applicant' + (visible !== 1 ? 's' : '');
    document.getElementById('visibleCount').textContent = label;
  }
</script>

</body>
</html>
