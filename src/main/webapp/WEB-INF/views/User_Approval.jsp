<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.List" %>
<%@ page import="com.Job_Recommendation_System.Model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Approval - Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link href="assets/css/nav.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Inter', Arial, sans-serif;
            background-color: #f5f7fa;
            color: #333;
        }



        /* ── Page Header ── */
        .page-header {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            padding: 40px 20px 35px;
            color: white;
            padding-top:150px;
        }

        .page-header-inner {
            max-width: 1400px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .page-header h1 {
            font-size: 26px;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .page-header p {
            font-size: 14px;
            opacity: 0.88;
        }

        .pending-badge {
            background: rgba(255,255,255,0.25);
            border: 1px solid rgba(255,255,255,0.4);
            padding: 10px 20px;
            border-radius: 30px;
            font-size: 15px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        /* ── Main Container ── */
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px 20px 50px;
        }

        /* ── Empty State ── */
        .empty-state {
            background: white;
            border-radius: 12px;
            padding: 70px 30px;
            text-align: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .empty-state i {
            font-size: 56px;
            color: #c8d6e5;
            display: block;
            margin-bottom: 15px;
        }

        .empty-state h3 { font-size: 20px; color: #555; margin-bottom: 8px; }
        .empty-state p  { font-size: 14px; color: #999; }

        /* ── Cards Grid ── */
        .cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 24px;
        }

        /* ── User Card ── */
        .user-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: 1px solid #eaecf0;
        }

        .user-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 24px rgba(74,144,226,0.15);
        }

        /* ── Card Top Banner ── */
        .card-banner {
            height: 70px;
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            position: relative;
        }

        /* ── Avatar ── */
        .avatar-wrap {
            position: absolute;
            bottom: -40px;
            left: 50%;
            transform: translateX(-50%);
        }

        .avatar-wrap img,
        .avatar-placeholder {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            border: 4px solid white;
            object-fit: cover;
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
        }

        .avatar-placeholder {
            background: linear-gradient(135deg, #e3f0ff 0%, #cce0ff 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            color: #4a90e2;
        }

        /* ── Card Body ── */
        .card-body {
            padding: 55px 24px 24px;
            text-align: center;
        }

        .user-name {
            font-size: 18px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 4px;
        }

        .user-status-chip {
            display: inline-block;
            background: #fff3e0;
            color: #e67e22;
            font-size: 11px;
            font-weight: 600;
            padding: 3px 12px;
            border-radius: 20px;
            margin-bottom: 18px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* ── Info List ── */
        .info-list {
            text-align: left;
            margin-bottom: 20px;
            border-top: 1px solid #f0f0f0;
            padding-top: 16px;
        }

        .info-item {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            padding: 7px 0;
            font-size: 13px;
            color: #555;
            border-bottom: 1px solid #f8f8f8;
        }

        .info-item:last-child { border-bottom: none; }

        .info-item i {
            color: #4a90e2;
            font-size: 15px;
            flex-shrink: 0;
            margin-top: 1px;
        }

        .info-item span { word-break: break-word; line-height: 1.4; }

        .info-label {
            font-weight: 600;
            color: #888;
            font-size: 11px;
            text-transform: uppercase;
            display: block;
            margin-bottom: 1px;
        }

        /* ── Action Buttons ── */
        .card-actions {
            display: flex;
            gap: 10px;
        }

        .btn-approve,
        .btn-reject {
            flex: 1;
            padding: 10px 15px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            border: none;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
        }

        .btn-approve {
            background: #e8f5e9;
            color: #28a745;
            border: 1.5px solid #c3e6cb;
        }

        .btn-approve:hover {
            background: #28a745;
            color: white;
            border-color: #28a745;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(40,167,69,0.3);
        }

        .btn-reject {
            background: #ffebee;
            color: #dc3545;
            border: 1.5px solid #f5c6cb;
        }

        .btn-reject:hover {
            background: #dc3545;
            color: white;
            border-color: #dc3545;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(220,53,69,0.3);
        }

        /* ── Alert Toast ── */
        .toast-container {
            position: fixed;
            top: 105px;
            right: 20px;
            z-index: 9999;
        }

        .toast {
            min-width: 280px;
            padding: 14px 18px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.12);
            animation: slideIn 0.3s ease;
             margin-bottom: 8px;
        }

        .toast.success { background: #d4edda; color: #155724; border-left: 4px solid #28a745; }
        .toast.error   { background: #f8d7da; color: #721c24; border-left: 4px solid #dc3545; }

        @keyframes slideIn {
            from { transform: translateX(120px); opacity: 0; }
            to   { transform: translateX(0);     opacity: 1; }
        }

        /* ── Responsive ── */
        @media (max-width: 768px) {
            .navmenu ul { flex-direction: column; }
            .nav-container { flex-direction: column; height: auto; padding: 15px; gap: 10px; }
            .cards-grid { grid-template-columns: 1fr; }
            .page-header-inner { flex-direction: column; align-items: flex-start; }
        }

        .wo\/4 {
                        width: 40%;
                      }
    </style>
</head>
<body>

    <!-- ── Alert Toast from server ── -->
    <div class="toast-container" id="toastContainer"></div>
    <script>
        <% if (request.getAttribute("msg") != null) { %>
            window.addEventListener('DOMContentLoaded', function() {
                showToast("<%= request.getAttribute("msg") %>", "success");
            });
        <% } %>
    </script>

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
                   <li><a href="${pageContext.request.contextPath}/Admin_Home" class="xl ">Home</a></li>
                   <li><a href="${pageContext.request.contextPath}/User_Approval" class="xl mk ">User Approval</a></li>
                   <li><a href="${pageContext.request.contextPath}/Company_Approval" class="xl  ${currentPage eq 'User_Login' ? 'active' : ''}">Company Approval</a></li>
                   <li><a href="${pageContext.request.contextPath}/" class="xl">Logout</a></li>
                </ul>
              </nav>
            </div>
          </div>
        </header>
    <!-- ── Page Header ── -->
    <%
        List<User> pendingUsers = (List<User>) request.getAttribute("pendingUsers");
        int pendingCount = (pendingUsers != null) ? pendingUsers.size() : 0;
    %>
    <div class="page-header">
        <div class="page-header-inner">
            <div>
                <h1>User Registration Requests</h1>
                <p>Review and approve or reject pending user registrations</p>
            </div>
            <div class="pending-badge">
                <i class="bi bi-hourglass-split"></i>
                <%= pendingCount %> Pending
            </div>
        </div>
    </div>

    <!-- ── Main Content ── -->
    <div class="main-container">

        <% if (pendingUsers == null || pendingUsers.isEmpty()) { %>

            <div class="empty-state">
                <i class="bi bi-person-check-fill"></i>
                <h3>All caught up!</h3>
                <p>There are no pending user registrations to review right now.</p>
            </div>

        <% } else { %>

            <div class="cards-grid">
                <c:forEach var="user" items="${pendingUsers}">
                    <div class="user-card" id="card-${user.id}">

                        <!-- Blue banner + avatar -->
                        <div class="card-banner">
                            <div class="avatar-wrap">
                                <c:choose>
                                    <c:when test="${not empty user.imageBase64}">
                                        <img src="data:image/jpeg;base64,${user.imageBase64}"
                                             alt="${user.fullname}">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="avatar-placeholder">
                                            <i class="bi bi-person-fill"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <!-- Card body -->
                        <div class="card-body">
                            <div class="user-name">${user.fullname}</div>
                            <span class="user-status-chip">
                                <i class="bi bi-clock"></i> Pending Approval
                            </span>

                            <!-- Info list -->
                            <div class="info-list">
                                <div class="info-item">
                                    <i class="bi bi-envelope-fill"></i>
                                    <span>
                                        <em class="info-label">Email</em>
                                        ${user.email}
                                    </span>
                                </div>
                                <div class="info-item">
                                    <i class="bi bi-phone-fill"></i>
                                    <span>
                                        <em class="info-label">Mobile</em>
                                        ${user.mobile}
                                    </span>
                                </div>
                                <div class="info-item">
                                    <i class="bi bi-geo-alt-fill"></i>
                                    <span>
                                        <em class="info-label">Address</em>
                                        ${user.address}
                                    </span>
                                </div>
                                <c:if test="${not empty user.dob}">
                                    <div class="info-item">
                                        <i class="bi bi-calendar3"></i>
                                        <span>
                                            <em class="info-label">Date of Birth</em>
                                            ${user.dob}
                                        </span>
                                    </div>
                                </c:if>
                            </div>

                            <!-- Approve / Reject -->
                            <div class="card-actions">
                                <form action="updateUserStatus" method="post" style="flex:1; margin:0;">
                                    <input type="hidden" name="userId" value="${user.id}">
                                    <button class="btn-approve" type="submit"
                                            name="action" value="approve"
                                            onclick="animateCard(${user.id}, 'approve')">
                                        <i class="bi bi-check-circle-fill"></i> Approve
                                    </button>
                                </form>

                                <form action="updateUserStatus" method="post" style="flex:1; margin:0;">
                                    <input type="hidden" name="userId" value="${user.id}">
                                    <button class="btn-reject" type="submit"
                                            name="action" value="reject"
                                            onclick="animateCard(${user.id}, 'reject')">
                                        <i class="bi bi-x-circle-fill"></i> Reject
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>

        <% } %>
    </div>

    <script>
        // ── Toast helper ──
        function showToast(message, type) {
            const container = document.getElementById('toastContainer');
            const toast = document.createElement('div');
            toast.className = 'toast ' + (type || 'success');
            const icon = type === 'error'
                ? 'bi-exclamation-circle-fill'
                : 'bi-check-circle-fill';
            toast.innerHTML = '<i class="bi ' + icon + '"></i> ' + message;
            container.appendChild(toast);
            setTimeout(function() { toast.remove(); }, 3500);
        }

        // ── Card fade-out on action ──
        function animateCard(userId, action) {
            const card = document.getElementById('card-' + userId);
            if (!card) return;
            card.style.transition = 'all 0.4s ease';
            card.style.opacity   = '0';
            card.style.transform = 'scale(0.95)';
        }
    </script>

</body>
</html>
