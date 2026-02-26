<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Company Chat Requests</title>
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
      max-width: 1200px;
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

    /* ─── page wrapper ─── */
    .page-body {
      max-width: 1200px;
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

    /* ─── companies grid ─── */
    .companies-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
      gap: 18px;
    }

    /* ─── company card ─── */
    .company-card {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,.07);
      border: 1px solid #e4e7ec;
      overflow: hidden;
      transition: box-shadow .25s, transform .25s;
    }

    .company-card:hover {
      box-shadow: 0 4px 16px rgba(0,0,0,.11);
      transform: translateY(-2px);
    }

    /* left colour accent strip driven by status */
    .company-card.status-none       { border-left: 5px solid #4a90e2; }
    .company-card.status-pending    { border-left: 5px solid #f39c12; }
    .company-card.status-accepted   { border-left: 5px solid #27ae60; }
    .company-card.status-rejected   { border-left: 5px solid #e74c3c; }

    /* card header with company logo */
    .company-header {
      padding: 20px 22px 14px;
      display: flex;
      align-items: center;
      gap: 15px;
    }

    .company-logo {
      width: 60px;
      height: 60px;
      background: linear-gradient(135deg, #4a90e2, #357abd);
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      font-size: 24px;
      font-weight: 700;
      flex-shrink: 0;
    }

    .company-info h3 {
      font-size: 17px;
      font-weight: 600;
      color: #1a1a1a;
      margin-bottom: 4px;
    }

    .industry-badge {
      display: inline-block;
      background: #f3f4f6;
      color: #4a90e2;
      padding: 4px 12px;
      border-radius: 20px;
      font-size: 12px;
      font-weight: 600;
    }

    /* company details */
    .company-details {
      padding: 0 22px 16px;
    }

    .detail-row {
      display: flex;
      align-items: start;
      gap: 10px;
      margin-bottom: 10px;
      font-size: 13px;
    }

    .detail-icon {
      color: #4a90e2;
      font-size: 15px;
      min-width: 20px;
    }

    .detail-label {
      color: #6b7280;
      font-weight: 600;
      min-width: 70px;
    }

    .detail-value {
      color: #374151;
      flex: 1;
    }

    .detail-value a {
      color: #4a90e2;
      text-decoration: none;
      transition: color 0.3s;
    }

    .detail-value a:hover {
      color: #357abd;
      text-decoration: underline;
    }

    /* HR info box */
    .hr-info {
      background: #f9fafb;
      padding: 12px 22px;
      border-top: 1px solid #f0f1f3;
      border-bottom: 1px solid #f0f1f3;
      margin-bottom: 16px;
    }

    .hr-info strong {
      color: #1a1a1a;
      font-size: 13px;
    }

    /* action area */
    .action-area {
      padding: 0 22px 20px;
    }

    .request-btn, .chat-btn {
      width: 100%;
      padding: 12px 24px;
      border: none;
      border-radius: 6px;
      font-size: 14px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.25s;
      text-transform: none;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
    }

    .request-btn {
      background: linear-gradient(135deg, #4a90e2, #357abd);
      color: white;
      box-shadow: 0 2px 6px rgba(74, 144, 226, 0.3);
    }

    .request-btn:hover {
      box-shadow: 0 4px 12px rgba(74, 144, 226, 0.4);
      transform: translateY(-1px);
    }

    .request-btn:active {
      transform: translateY(0);
    }

    .chat-btn {
      background: linear-gradient(135deg, #27ae60, #229954);
      color: white;
      box-shadow: 0 2px 6px rgba(39, 174, 96, 0.3);
      text-decoration: none;
      display: flex;
    }

    .chat-btn:hover {
      box-shadow: 0 4px 12px rgba(39, 174, 96, 0.4);
      transform: translateY(-1px);
    }

    /* Status buttons */
    .status-pending {
      cursor: default;
    }

    .status-pending:hover {
      transform: none;
    }

    .status-pending i.bi-hourglass-split {
      animation: rotate 2s linear infinite;
      display: inline-block;
    }

    @keyframes rotate {
      from { transform: rotate(0deg); }
      to { transform: rotate(360deg); }
    }

    .status-rejected {
      background: linear-gradient(135deg, #e74c3c, #c0392b);
      color: white;
      cursor: default;
    }

    .status-rejected:hover {
      transform: none;
    }

    /* ─── responsive ─── */
    @media (max-width: 768px) {
      .header-inner {
        flex-direction: column;
        align-items: flex-start;
      }

      .summary-pills {
        width: 100%;
      }

      .companies-grid {
        grid-template-columns: 1fr;
      }

      .company-header {
        flex-direction: column;
        align-items: flex-start;
      }

      .toolbar {
        flex-direction: column;
        align-items: flex-start;
      }

      .filter-select {
        width: 100%;
      }
    }

    @media (max-width: 400px) {
      .companies-grid {
        grid-template-columns: 1fr;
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
                     <li><a href="${pageContext.request.contextPath}/viewJobs" class="xl">Job Details</a></li>
                     <li><a href="${pageContext.request.contextPath}/ApplicationStatus" class="xl">Application Status</a></li>
                     <li><a href="${pageContext.request.contextPath}/User_Chat_Requests" class="xl mk">Chat</a></li>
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
      <h1><i class="bi bi-buildings"></i> Company Chat Requests</h1>
      <p>Connect with companies and start meaningful conversations</p>
    </div>

    <!-- quick-summary pills -->
    <c:if test="${not empty companies}">
      <div class="summary-pills">
        <c:set var="totalCount"    value="${fn:length(companies)}" />
        <c:set var="pendingCount"  value="0" />
        <c:set var="activeCount"   value="0" />

        <c:forEach var="company" items="${companies}">
          <c:set var="req" value="${requestMap[company.id]}" />
          <c:if test="${req != null && req.status == 'PENDING'}">
            <c:set var="pendingCount" value="${pendingCount + 1}" />
          </c:if>
          <c:if test="${req != null && req.status == 'ACCEPTED'}">
            <c:set var="activeCount" value="${activeCount + 1}" />
          </c:if>
        </c:forEach>

        <div class="pill"><span class="dot dot-blue"></span>Total: ${totalCount}</div>
        <c:if test="${pendingCount > 0}">
          <div class="pill"><span class="dot dot-orange"></span>Pending: ${pendingCount}</div>
        </c:if>
        <c:if test="${activeCount > 0}">
          <div class="pill"><span class="dot dot-green"></span>Active: ${activeCount}</div>
        </c:if>
      </div>
    </c:if>
  </div>
</div>

<!-- ═══════ PAGE BODY ═══════ -->
<div class="page-body">

  <!-- toolbar -->
  <c:if test="${not empty companies}">
    <div class="toolbar">
      <div class="toolbar-left">
        <span>Showing ${companies.size()} compan<c:choose><c:when test="${companies.size() == 1}">y</c:when><c:otherwise>ies</c:otherwise></c:choose></span>
      </div>
      <div>
        <select class="filter-select" id="statusFilter" onchange="filterCards()">
          <option value="ALL">All Companies</option>
          <option value="NONE">Available</option>
          <option value="PENDING">Pending Requests</option>
          <option value="ACCEPTED">Active Chats</option>
          <option value="REJECTED">Rejected</option>
        </select>
      </div>
    </div>
  </c:if>

  <!-- ─── empty state ─── -->
  <c:if test="${empty companies}">
    <div class="empty-state">
      <i class="bi bi-buildings"></i>
      <h3>No companies available</h3>
      <p>There are currently no companies to connect with. Please check back later.</p>
    </div>
  </c:if>

  <!-- ─── company cards ─── -->
  <c:if test="${not empty companies}">
    <div class="companies-grid">
      <c:forEach var="company" items="${companies}">
        <c:set var="req" value="${requestMap[company.id]}" />

        <!-- Determine status class -->
        <c:choose>
          <c:when test="${req == null}">
            <c:set var="statusClass" value="none" />
            <c:set var="dataStatus" value="NONE" />
          </c:when>
          <c:when test="${req.status == 'PENDING'}">
            <c:set var="statusClass" value="pending" />
            <c:set var="dataStatus" value="PENDING" />
          </c:when>
          <c:when test="${req.status == 'ACCEPTED'}">
            <c:set var="statusClass" value="accepted" />
            <c:set var="dataStatus" value="ACCEPTED" />
          </c:when>
          <c:when test="${req.status == 'REJECTED'}">
            <c:set var="statusClass" value="rejected" />
            <c:set var="dataStatus" value="REJECTED" />
          </c:when>
        </c:choose>

        <div class="company-card status-${statusClass}" data-status="${dataStatus}">

          <!-- company header with logo -->
          <div class="company-header">
            <div class="company-logo">
              ${fn:substring(company.companyName, 0, 1)}
            </div>
            <div class="company-info">
              <h3>${company.companyName}</h3>
              <span class="industry-badge">${company.industryType}</span>
            </div>
          </div>

          <!-- company details -->
          <div class="company-details">
            <div class="detail-row">
              <span class="detail-icon"><i class="bi bi-envelope"></i></span>
              <span class="detail-label">Email:</span>
              <span class="detail-value">${company.companyEmail}</span>
            </div>
            <div class="detail-row">
              <span class="detail-icon"><i class="bi bi-telephone"></i></span>
              <span class="detail-label">Contact:</span>
              <span class="detail-value">${company.companyPhone}</span>
            </div>
            <div class="detail-row">
              <span class="detail-icon"><i class="bi bi-globe"></i></span>
              <span class="detail-label">Website:</span>
              <span class="detail-value">
                <a href="${company.companyWebsite}" target="_blank">
                  ${fn:replace(fn:replace(company.companyWebsite, 'https://', ''), 'http://', '')}
                </a>
              </span>
            </div>
          </div>

          <!-- HR info -->
          <div class="hr-info">
            <strong><i class="bi bi-person-badge"></i> HR Contact:</strong> ${company.hrName}
          </div>

          <!-- action buttons -->
          <div class="action-area">
            <c:choose>
              <c:when test="${req != null && req.status == 'ACCEPTED'}">
                <a href="userchat/${req.id}" class="chat-btn">
                  <i class="bi bi-chat-dots"></i> Start Chat
                </a>
              </c:when>

              <c:when test="${req != null && req.status == 'PENDING'}">
                <button class="request-btn status-pending" disabled>
                  <i class="bi bi-hourglass-split"></i> Request Pending
                </button>
              </c:when>

              <c:when test="${req != null && req.status == 'REJECTED'}">
                <button class="request-btn status-rejected" disabled>
                  <i class="bi bi-x-circle"></i> Request Rejected
                </button>
              </c:when>

              <c:otherwise>
                <form action="requestChat" method="post" style="margin: 0;">
                  <input type="hidden" name="companyId" value="${company.id}" />
                  <button type="submit" class="request-btn">
                    <i class="bi bi-send"></i> Request Chat Access
                  </button>
                </form>
              </c:otherwise>
            </c:choose>
          </div>

        </div><!-- end .company-card -->
      </c:forEach>
    </div>
  </c:if>

</div><!-- end .page-body -->

<!-- ═══════ FILTER SCRIPT ═══════ -->
<script>
  function filterCards() {
    var chosen = document.getElementById('statusFilter').value;
    var cards  = document.querySelectorAll('.company-card');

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
