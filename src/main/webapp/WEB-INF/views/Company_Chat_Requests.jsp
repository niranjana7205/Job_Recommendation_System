<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Chat Requests</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link href="assets/css/nav.css" rel="stylesheet">
  <style>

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
      max-width: 860px;
      margin: 0 auto;
      padding: 0 22px;
      display: flex;
      justify-content: space-between;
      align-items: flex-end;
      flex-wrap: wrap;
      gap: 14px;
    }

    .header h1      { color:#fff; font-size:26px; font-weight:600; }
    .header h1 i    { margin-right:10px; }
    .header p       { color:rgba(255,255,255,.82); font-size:14px; margin-top:5px; }

    /* header pills */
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

    .pill .dot { width:9px; height:9px; border-radius:50%; }
    .dot-orange  { background:#ffeaa7; }
    .dot-green   { background:#55efc4; }
    .dot-red     { background:#fd79a8; }

    /* ─── page body ─── */
    .page-body {
      max-width: 860px;
      margin: -24px auto 40px;
      padding: 0 22px;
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

    .empty-state i  { font-size:56px; color:#d0d5dd; margin-bottom:18px; }
    .empty-state h3 { font-size:19px; color:#333; margin-bottom:8px; }
    .empty-state p  { color:#888; font-size:14px; max-width:380px; margin:0 auto; }

    /* ─── request card ─── */
    .req-card {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,.07);
      border: 1px solid #e4e7ec;
      margin-bottom: 14px;
      overflow: hidden;
      transition: box-shadow .25s;
    }

    .req-card:hover { box-shadow: 0 4px 16px rgba(0,0,0,.11); }

    /* left colour strip by status */
    .req-card.st-pending  { border-left: 5px solid #f39c12; }
    .req-card.st-accepted { border-left: 5px solid #27ae60; }
    .req-card.st-rejected { border-left: 5px solid #e74c3c; }

    /* ─── card layout ─── */
    .card-body {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 20px 22px;
      gap: 18px;
      flex-wrap: wrap;
    }

    /* ─── left: avatar + user info ─── */
    .user-section {
      display: flex;
      align-items: center;
      gap: 16px;
    }

    .avatar {
      width: 48px;
      height: 48px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      color: #fff;
      font-size: 18px;
      font-weight: 700;
      flex-shrink: 0;
    }

    .avatar.pending  { background: linear-gradient(135deg, #f39c12, #e67e22); }
    .avatar.accepted { background: linear-gradient(135deg, #27ae60, #1e8449); }
    .avatar.rejected { background: linear-gradient(135deg, #e74c3c, #c0392b); }

    .user-info h3 {
      font-size: 16px;
      font-weight: 600;
      color: #1a1a1a;
      margin-bottom: 5px;
    }

    .user-meta {
      display: flex;
      flex-wrap: wrap;
      gap: 14px;
    }

    .user-meta span {
      font-size: 13px;
      color: #666;
      display: flex;
      align-items: center;
      gap: 5px;
    }

    .user-meta i { color:#4a90e2; font-size:14px; }

    /* ─── right: badge + actions ─── */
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
      padding: 5px 14px;
      border-radius: 18px;
      font-size: 13px;
      font-weight: 600;
    }

    .status-badge .badge-dot { width:8px; height:8px; border-radius:50%; }

    .badge-pending  { background:#fef5e7; color:#e67e22; }
    .badge-pending .badge-dot  { background:#e67e22; }

    .badge-accepted { background:#eafaf1; color:#27ae60; }
    .badge-accepted .badge-dot { background:#27ae60; }

    .badge-rejected { background:#fdedec; color:#e74c3c; }
    .badge-rejected .badge-dot { background:#e74c3c; }

    /* ─── action buttons ─── */
    .action-row {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    /* shared button base */
    .btn {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 8px 18px;
      border-radius: 6px;
      font-size: 13px;
      font-weight: 600;
      font-family: inherit;
      cursor: pointer;
      border: none;
      transition: transform .2s, box-shadow .2s;
      white-space: nowrap;
    }

    .btn:hover {
      transform: translateY(-1px);
    }

    /* Accept – green */
    .btn-accept {
      background: linear-gradient(135deg, #27ae60, #1e8449);
      color: #fff;
      box-shadow: 0 2px 6px rgba(39,174,96,.3);
    }

    .btn-accept:hover { box-shadow: 0 4px 10px rgba(39,174,96,.4); }

    /* Reject – red */
    .btn-reject {
      background: linear-gradient(135deg, #e74c3c, #c0392b);
      color: #fff;
      box-shadow: 0 2px 6px rgba(231,76,60,.3);
    }

    .btn-reject:hover { box-shadow: 0 4px 10px rgba(231,76,60,.4); }

    /* Open Chat – blue outlined */
    .btn-chat {
      background: linear-gradient(135deg, #4a90e2, #357abd);
      color: #fff;
      box-shadow: 0 2px 6px rgba(74,144,226,.3);
      text-decoration: none;
    }

    .btn-chat:hover { box-shadow: 0 4px 10px rgba(74,144,226,.4); }

    /* forms sit inline, no extra spacing */
    .action-row form { display: inline; }

    /* ─── responsive ─── */
    @media (max-width: 580px) {
      .header-inner { flex-direction:column; align-items:flex-start; }
      .pills { display:none; }

      .card-body { flex-direction:column; align-items:flex-start; }
      .card-right { align-items:flex-start; }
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
                    <li><a href="${pageContext.request.contextPath}/shortlistedApplicants" class="xl">Shortlist</a></li>
                    <li><a href="${pageContext.request.contextPath}/Company_Chat_Requests" class="xl mk">Chat</a></li>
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
      <h1><i class="bi bi-chat-dots"></i>Chat Requests</h1>
      <p>Users who want to connect with you</p>
    </div>

    <!-- summary pills counted in JSTL -->
    <c:if test="${not empty requests}">
      <c:set var="cPending"  value="0" />
      <c:set var="cAccepted" value="0" />
      <c:set var="cRejected" value="0" />
      <c:forEach items="${requests}" var="req">
        <c:if test="${req.status == 'PENDING'}">  <c:set var="cPending"  value="${cPending  + 1}" /></c:if>
        <c:if test="${req.status == 'ACCEPTED'}"> <c:set var="cAccepted" value="${cAccepted + 1}" /></c:if>
        <c:if test="${req.status == 'REJECTED'}"> <c:set var="cRejected" value="${cRejected + 1}" /></c:if>
      </c:forEach>

      <div class="pills">
        <c:if test="${cPending  > 0}"><div class="pill"><span class="dot dot-orange"></span>Pending: ${cPending}</div></c:if>
        <c:if test="${cAccepted > 0}"><div class="pill"><span class="dot dot-green"></span>Accepted: ${cAccepted}</div></c:if>
        <c:if test="${cRejected > 0}"><div class="pill"><span class="dot dot-red"></span>Rejected: ${cRejected}</div></c:if>
      </div>
    </c:if>
  </div>
</div>

<!-- ═══════ PAGE BODY ═══════ -->
<div class="page-body">

  <!-- ─── empty ─── -->
  <c:if test="${empty requests}">
    <div class="empty-state">
      <i class="bi bi-chat-square"></i>
      <h3>No chat requests yet</h3>
      <p>When a user sends you a chat request it will appear here.</p>
    </div>
  </c:if>

  <!-- ─── cards ─── -->
  <c:forEach var="req" items="${requests}">

    <!-- pre-compute every class string with c:set — no comments, no text, inside c:choose -->
    <c:choose>
      <c:when  test="${req.status == 'PENDING'}">  <c:set var="stripClass"  value="st-pending" />  <c:set var="avatarClass" value="pending" />  <c:set var="badgeClass"  value="badge-pending" />  <c:set var="badgeLabel"  value="Pending" /></c:when>
      <c:when  test="${req.status == 'ACCEPTED'}"> <c:set var="stripClass"  value="st-accepted" /> <c:set var="avatarClass" value="accepted" /> <c:set var="badgeClass"  value="badge-accepted" /> <c:set var="badgeLabel"  value="Accepted" /></c:when>
      <c:otherwise>                                <c:set var="stripClass"  value="st-rejected" /> <c:set var="avatarClass" value="rejected" /> <c:set var="badgeClass"  value="badge-rejected" /> <c:set var="badgeLabel"  value="Rejected" /></c:otherwise>
    </c:choose>

    <div class="req-card ${stripClass}">
      <div class="card-body">

        <!-- LEFT: avatar + user details -->
        <div class="user-section">
          <div class="avatar ${avatarClass}" id="av-${req.id}"></div>

          <div class="user-info">
            <h3>${req.user.fullname}</h3>
            <div class="user-meta">
              <span><i class="bi bi-envelope"></i>${req.user.email}</span>
              <span><i class="bi bi-telephone"></i>${req.user.mobile}</span>
            </div>
          </div>
        </div>

        <!-- RIGHT: badge + action buttons -->
        <div class="card-right">
          <span class="status-badge ${badgeClass}">
            <span class="badge-dot"></span>
            ${badgeLabel}
          </span>

          <div class="action-row">
            <!-- PENDING → Accept / Reject -->
            <c:if test="${req.status == 'PENDING'}">
              <form action="updateChatRequestStatus" method="post">
                <input type="hidden" name="requestId" value="${req.id}">
                <input type="hidden" name="action"    value="accept">
                <button type="submit" class="btn btn-accept">
                  <i class="bi bi-check-lg"></i> Accept
                </button>
              </form>

              <form action="updateChatRequestStatus" method="post">
                <input type="hidden" name="requestId" value="${req.id}">
                <input type="hidden" name="action"    value="reject">
                <button type="submit" class="btn btn-reject">
                  <i class="bi bi-x-lg"></i> Reject
                </button>
              </form>
            </c:if>

            <!-- ACCEPTED → Open Chat -->
            <c:if test="${req.status == 'ACCEPTED'}">
              <a href="companychat/${req.id}" class="btn btn-chat">
                <i class="bi bi-chat-fill"></i> Open Chat
              </a>
            </c:if>
          </div>
        </div>

      </div><!-- end card-body -->
    </div><!-- end req-card -->
  </c:forEach>

</div><!-- end page-body -->

<!-- ═══════ avatar initials (zero template literals) ═══════ -->
<script>
  (function() {
    var cards = document.querySelectorAll('.req-card');
    for (var i = 0; i < cards.length; i++) {
      var nameEl  = cards[i].querySelector('.user-info h3');
      var avatarEl = cards[i].querySelector('.avatar');
      if (!nameEl || !avatarEl) continue;

      var parts    = nameEl.textContent.trim().split(/\s+/);
      var initials = '';
      if (parts.length >= 2) {
        initials = parts[0].charAt(0) + parts[parts.length - 1].charAt(0);
      } else if (parts.length === 1) {
        initials = parts[0].charAt(0);
      }
      avatarEl.textContent = initials.toUpperCase();
    }
  })();
</script>

</body>
</html>
