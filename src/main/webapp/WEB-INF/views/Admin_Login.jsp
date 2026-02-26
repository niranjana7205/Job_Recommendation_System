<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - JobMatch</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link href="assets/css/nav.css" rel="stylesheet">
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
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .header {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            padding: 40px 0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            padding-top: 150px;
        }

        .header-content {
            max-width: 900px;
            margin: 0 auto;
            padding: 0 20px;
            text-align: center;
        }

        .header h1 {
            color: white;
            font-size: 32px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .header p {
            color: rgba(255,255,255,0.9);
            font-size: 16px;
        }

        .formbold-main-wrapper {
            width: 600px;
            margin: -30px auto 40px;
            padding: 0 20px;
        }

        .formbold-form-wrapper {
            background: white;
            border-radius: 12px;
            padding: 40px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }

        .header-section {
            text-align: center;
            margin-bottom: 35px;
        }

        .admin-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
        }

        .admin-icon i {
            font-size: 36px;
            color: white;
        }

        .header-title {
            font-size: 28px;
            font-weight: 600;
            color: #1a1a1a;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #666;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .formbold-mb-3 {
            margin-bottom: 25px;
        }

        .formbold-form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #333;
            font-size: 14px;
        }

        .formbold-form-label i {
            color: #4a90e2;
            margin-right: 5px;
        }

        .formbold-form-input {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #d0d5dd;
            border-radius: 6px;
            font-size: 14px;
            font-family: 'Inter', Arial, sans-serif;
            background-color: #fff;
            transition: all 0.3s ease;
        }

        .formbold-form-input:focus {
            outline: none;
            border-color: #4a90e2;
            box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.1);
        }

        .formbold-form-input::placeholder {
            color: #999;
        }

        .help-text {
            font-size: 12px;
            color: #666;
            margin-top: 5px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .help-text i {
            color: #4a90e2;
        }

        .formbold-btn {
            width: 100%;
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            color: white;
            border: none;
            padding: 14px 40px;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 2px 8px rgba(74, 144, 226, 0.3);
            margin-top: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .formbold-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(74, 144, 226, 0.4);
        }

        .formbold-btn:disabled {
            opacity: 0.7;
            cursor: not-allowed;
            transform: none;
        }

        .back-link {
            text-align: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 2px solid #f2f4f7;
            font-size: 14px;
        }

        .back-link a {
            color: #4a90e2;
            text-decoration: none;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: all 0.3s ease;
        }

        .back-link a:hover {
            gap: 8px;
        }

        .alert {
            padding: 15px 20px;
            border-radius: 6px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 14px;
            animation: slideDown 0.3s ease-out;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .alert-error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .alert i {
            font-size: 20px;
        }

        .security-note {
            background: linear-gradient(135deg, #f0f7ff 0%, #e8f4ff 100%);
            border: 1px solid #d0e7ff;
            border-radius: 8px;
            padding: 15px;
            margin-top: 20px;
            font-size: 13px;
            color: #555;
            display: flex;
            align-items: flex-start;
            gap: 10px;
        }

        .security-note i {
            color: #4a90e2;
            font-size: 18px;
            margin-top: 2px;
        }

        @media (max-width: 576px) {
            .formbold-main-wrapper {
                width: 100%;
            }

            .formbold-form-wrapper {
                padding: 25px 20px;
            }

            .header h1 {
                font-size: 26px;
            }

            .admin-icon {
                width: 70px;
                height: 70px;
            }

            .admin-icon i {
                font-size: 32px;
            }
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
           <li><a href="${pageContext.request.contextPath}/" class="xl  ${currentPage eq 'home' ? 'active' : ''}">Home</a></li>
           <li><a href="${pageContext.request.contextPath}/User_Register" class="xl  ${currentPage eq 'User_Register' ? 'active' : ''}">User Register</a></li>
           <li><a href="${pageContext.request.contextPath}/User_Login" class="xl  ${currentPage eq 'User_Login' ? 'active' : ''}">User Login</a></li>
           <li><a href="${pageContext.request.contextPath}/Company_Register" class="xl ${currentPage eq 'Company_Register' ? 'active' : ''}">Company Register</a></li>
           <li><a href="${pageContext.request.contextPath}/Company_Login" class="xl ${currentPage eq 'Company_Login' ? 'active' : ''}">Company Login</a></li>
           <li><a href="${pageContext.request.contextPath}/AdminLogin" class="xl mk ${currentPage eq 'Admin_Login' ? 'active' : ''}">Admin Login</a></li>
        </ul>
      </nav>
    </div>
  </div>
</header>
    <!-- Header -->
    <div class="header">
        <div class="header-content">
            <h1><i class="bi bi-shield-lock-fill"></i> Admin Portal</h1>
            <p>Secure access to administrative dashboard</p>
        </div>
    </div>

    <!-- Main Container -->
    <div class="formbold-main-wrapper">
        <div class="formbold-form-wrapper">

            <div class="header-section">
                <div class="admin-icon">
                    <i class="bi bi-shield-lock-fill"></i>
                </div>
                <h2 class="header-title">Admin Login</h2>
                <p class="subtitle">Enter your credentials to continue</p>
            </div>

            <!-- Error Alert -->
            <c:if test="${loginError == true}">
                <div class="alert alert-error">
                    <i class="bi bi-exclamation-circle-fill"></i>
                    <span>Invalid username or password. Please try again.</span>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/Admin_Login" method="post" id="adminLoginForm">

                <div class="formbold-mb-3">
                    <label for="username" class="formbold-form-label">
                        <i class="bi bi-person-fill"></i> Username
                    </label>
                    <input
                        type="text"
                        name="username"
                        id="username"
                        placeholder="Enter your username"
                        class="formbold-form-input"
                        required
                        autocomplete="username"
                    />
                    <div class="help-text">
                        <i class="bi bi-info-circle"></i> Enter your admin username
                    </div>
                </div>

                <div class="formbold-mb-3">
                    <label for="password" class="formbold-form-label">
                        <i class="bi bi-lock-fill"></i> Password
                    </label>
                    <input
                        type="password"
                        name="password"
                        id="password"
                        placeholder="Enter your password"
                        class="formbold-form-input"
                        required
                        autocomplete="current-password"
                    />
                    <div class="help-text">
                        <i class="bi bi-info-circle"></i> Enter your admin password
                    </div>
                </div>

                <button type="submit" class="formbold-btn" id="loginBtn">
                    <i class="bi bi-box-arrow-in-right"></i>
                    <span>Login Now</span>
                </button>

            </form>



            <div class="back-link">
                <a href="${pageContext.request.contextPath}/">
                    <i class="bi bi-arrow-left"></i>
                    Back to Home
                </a>
            </div>
        </div>
    </div>

    <script>
        // Form submission with loading state
        var form = document.getElementById('adminLoginForm');
        var loginBtn = document.getElementById('loginBtn');

        form.addEventListener('submit', function() {
            loginBtn.disabled = true;
            loginBtn.innerHTML = '<i class="bi bi-hourglass-split"></i><span>Logging in...</span>';
        });

        // Focus on username field on page load
        window.addEventListener('load', function() {
            document.getElementById('username').focus();
        });

        // Auto-dismiss error alert after 5 seconds
        var errorAlert = document.querySelector('.alert-error');
        if (errorAlert) {
            setTimeout(function() {
                errorAlert.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                errorAlert.style.opacity = '0';
                errorAlert.style.transform = 'translateY(-20px)';
                setTimeout(function() { errorAlert.remove(); }, 500);
            }, 5000);
        }
    </script>

</body>
</html>
