<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Shortlisted Applicants</title>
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
      max-width: 960px;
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
      font-size: 26px;
      font-weight: 600;
    }

    .header h1 i { margin-right: 10px; }

    .header p {
      color: rgba(255,255,255,.82);
      font-size: 14px;
      margin-top: 5px;
    }

    /* green count badge next to title */
    .count-badge {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      background: rgba(255,255,255,.2);
      color: #fff;
      padding: 8px 18px;
      border-radius: 22px;
      font-size: 15px;
      font-weight: 600;
    }

    .count-badge i { font-size: 18px; }

    /* ─── page wrapper ─── */
    .page-body {
      max-width: 960px;
      margin: -24px auto 40px;
      padding: 0 22px;
    }

    /* ─── search bar ─── */
    .toolbar {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,.07);
      border: 1px solid #e4e7ec;
      padding: 14px 18px;
      margin-bottom: 18px;
      display: flex;
      align-items: center;
      gap: 14px;
      flex-wrap: wrap;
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

    .toolbar-count {
      margin-left: auto;
      font-size: 13px;
      color: #666;
      font-weight: 500;
      white-space: nowrap;
    }

    /* ─── empty state ─── */
    .empty-state {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,.07);
      border: 1px solid #e4e7ec;
      padding: 72px 20px;
      text-align: center;
    }

    .empty-state i { font-size:58px; color:#d0d5dd; margin-bottom:18px; }
    .empty-state h3 { font-size:19px; color:#333; margin-bottom:8px; }
    .empty-state p { color:#888; font-size:14px; max-width:380px; margin:0 auto; }

    /* ─── table wrapper ─── */
    .table-wrap {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0,0,0,.08);
      border: 1px solid #e4e7ec;
      overflow: hidden;
    }

    /* ─── table ─── */
    table {
      width: 100%;
      border-collapse: collapse;
    }

    /* header row */
    thead tr {
      background: linear-gradient(135deg, #27ae60 0%, #1e8449 100%);
    }

    thead th {
      color: #fff;
      font-size: 13px;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: .5px;
      padding: 14px 18px;
      text-align: left;
      white-space: nowrap;
    }

    thead th i { margin-right: 6px; opacity: .85; }

    /* body rows */
    tbody tr {
      border-bottom: 1px solid #f0f1f3;
      transition: background .2s;
    }

    tbody tr:last-child { border-bottom: none; }

    tbody tr:hover { background: #f0faf4; }

    tbody td {
      padding: 15px 18px;
      font-size: 14px;
      color: #444;
      vertical-align: middle;
    }

    /* name cell – slightly bolder */
    .td-name {
      font-weight: 600;
      color: #1a1a1a;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    /* avatar circle with initials */
    .avatar {
      width: 36px;
      height: 36px;
      border-radius: 50%;
      background: linear-gradient(135deg, #27ae60, #1e8449);
      color: #fff;
      font-size: 14px;
      font-weight: 700;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
    }

    /* email / mobile – softer */
    .td-secondary { color: #666; }

    /* salary highlight */
    .salary-val {
      font-weight: 600;
      color: #27ae60;
    }

    /* date */
    .td-date { color: #888; font-size: 13px; }

    /* resume download button */
    .btn-resume {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      color: #27ae60;
      text-decoration: none;
      font-size: 13px;
      font-weight: 600;
      padding: 7px 15px;
      border: 1px solid #27ae60;
      border-radius: 6px;
      transition: all .25s;
      white-space: nowrap;
    }

    .btn-resume:hover {
      background: #27ae60;
      color: #fff;
    }

    /* ─── mobile: stack into cards ─── */
    @media (max-width: 640px) {
      .header-inner { flex-direction:column; align-items:flex-start; }

      .table-wrap { overflow-x: auto; -webkit-overflow-scrolling: touch; }

      table { min-width: 580px; }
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
                    <li><a href="${pageContext.request.contextPath}/companyApplicants" class="xl">User Details</a></li>
                    <li><a href="${pageContext.request.contextPath}/shortlistedApplicants" class="xl mk">Shortlist</a></li>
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
      <h1><i class="bi bi-person-check"></i>Shortlisted Applicants</h1>
      <p>Candidates who passed the review stage</p>
    </div>

    <c:if test="${not empty applicants}">
      <div class="count-badge">
        <i class="bi bi-check-circle"></i>
        ${applicants.size()} Shortlisted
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
      <h3>No shortlisted applicants yet</h3>
      <p>Candidates you shortlist from the Applicants page will appear here.</p>
    </div>
  </c:if>

  <!-- ─── table ─── -->
  <c:if test="${not empty applicants}">

    <!-- search bar -->
    <div class="toolbar">
      <div class="search-box">
        <i class="bi bi-search"></i>
        <input type="text" id="searchInput" placeholder="Search by name, email or salary" oninput="filterRows()">
      </div>
      <span class="toolbar-count" id="visibleCount">Showing ${applicants.size()} candidate<c:if test="${applicants.size() > 1}">s</c:if></span>
    </div>

    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th><i class="bi bi-person"></i>Name</th>
            <th><i class="bi bi-envelope"></i>Email</th>
            <th><i class="bi bi-telephone"></i>Mobile</th>
            <th><i class="bi bi-currency-rupee"></i>Desired Salary</th>
            <th><i class="bi bi-file-earmark"></i>Resume</th>
            <th><i class="bi bi-calendar3"></i>Applied Date</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="app" items="${applicants}">
            <!-- data-row is the searchable text; built entirely from EL, no JS needed -->
            <tr data-row="${app.userName} ${app.userEmail} ${app.desiredSalary}">

              <!-- name + avatar -->
              <td>
                <div class="td-name">
                  <div class="avatar" id="av-${app.id}"></div>
                  ${app.userName}
                </div>
              </td>

              <td class="td-secondary">${app.userEmail}</td>

              <td class="td-secondary">${app.userMobile}</td>

              <td><span class="salary-val">${app.desiredSalary}</span></td>

              <td>
                <a href="${pageContext.request.contextPath}/downloadResume?appliedJobId=${app.id}" class="btn-resume">
                  <i class="bi bi-download"></i> Download
                </a>
              </td>

              <td class="td-date">
                <fmt:formatDate value="${app.appliedDate}" pattern="dd MMM yyyy" />
              </td>

            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </c:if>

</div><!-- end page-body -->

<!-- ═══════ scripts (zero template literals) ═══════ -->
<script>
  // ── search filter ──
  function filterRows() {
    var keyword = document.getElementById('searchInput').value.toLowerCase();
    var rows    = document.querySelectorAll('tbody tr');
    var visible = 0;

    for (var i = 0; i < rows.length; i++) {
      var text = rows[i].getAttribute('data-row').toLowerCase();
      if (keyword === '' || text.indexOf(keyword) !== -1) {
        rows[i].style.display = '';
        visible++;
      } else {
        rows[i].style.display = 'none';
      }
    }

    var label = 'Showing ' + visible + ' candidate' + (visible !== 1 ? 's' : '');
    document.getElementById('visibleCount').textContent = label;
  }

  // ── avatar initials ──
  // Reads the name text that JSP already rendered into the .td-name span,
  // extracts up to 2 initials, and puts them in the avatar circle.
  (function() {
    var rows = document.querySelectorAll('tbody tr');
    for (var i = 0; i < rows.length; i++) {
      var nameDiv = rows[i].querySelector('.td-name');
      if (!nameDiv) continue;

      // last child text node is the name rendered by JSP
      var rawText = nameDiv.textContent.trim();
      var parts   = rawText.split(/\s+/);
      var initials = '';
      if (parts.length >= 2) {
        initials = parts[0].charAt(0) + parts[parts.length - 1].charAt(0);
      } else if (parts.length === 1) {
        initials = parts[0].charAt(0);
      }

      var avatar = nameDiv.querySelector('.avatar');
      if (avatar) avatar.textContent = initials.toUpperCase();
    }
  })();
</script>

</body>
</html>
