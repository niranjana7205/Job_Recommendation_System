<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String stage = (String) request.getAttribute("stage");
    if (stage == null) stage = "email";    // first step
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Login - JobMatch</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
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

        .header-title {
            font-size: 24px;
            font-weight: 600;
            color: #1a1a1a;
            margin-bottom: 10px;
            text-align: center;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .header-title::before {
            content: "🔐";
            font-size: 28px;
        }

        .subtitle {
            text-align: center;
            color: #666;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .stage-indicator {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 15px;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #f2f4f7;
        }

        .stage-step {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: #999;
            font-weight: 500;
        }

        .stage-step.active {
            color: #4a90e2;
        }

        .stage-step .step-number {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            background: #e0e0e0;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 12px;
        }

        .stage-step.active .step-number {
            background: #4a90e2;
            color: white;
        }

        .stage-step.completed .step-number {
            background: #28a745;
            color: white;
        }

        .stage-step.completed .step-number::before {
            content: "✓";
        }

        .stage-step.completed .step-text {
            display: none;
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

        .formbold-form-input[readonly] {
            background-color: #f9fafb;
            color: #666;
            cursor: not-allowed;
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

        .register-prompt {
            text-align: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 2px solid #f2f4f7;
            font-size: 14px;
            color: #666;
        }

        .register-prompt a {
            color: #4a90e2;
            text-decoration: none;
            font-weight: 600;
            margin-left: 5px;
        }

        .register-prompt a:hover {
            text-decoration: underline;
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

        .alert-success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .alert-error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .alert-info {
            background-color: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }

        .alert i {
            font-size: 20px;
        }

        .info-box {
            background: linear-gradient(135deg, #f0f7ff 0%, #e8f4ff 100%);
            border: 1px solid #d0e7ff;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 25px;
            font-size: 13px;
            color: #555;
        }

        .info-box i {
            color: #4a90e2;
            margin-right: 8px;
            font-size: 16px;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            color: #4a90e2;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }

        .back-link:hover {
            gap: 8px;
        }

        .resend-otp {
            text-align: center;
            margin-top: 15px;
            font-size: 13px;
            color: #666;
        }

        .resend-otp button {
            background: none;
            border: none;
            color: #4a90e2;
            cursor: pointer;
            font-weight: 600;
            text-decoration: underline;
            padding: 0;
            font-size: 13px;
        }

        .resend-otp button:hover {
            color: #357abd;
        }

        .resend-otp button:disabled {
            color: #999;
            cursor: not-allowed;
            text-decoration: none;
        }

        #countdown {
            color: #dc3545;
            font-weight: 600;
        }

        @media (max-width: 576px) {
            .formbold-form-wrapper {
                padding: 25px 20px;
            }

            .header h1 {
                font-size: 26px;
            }

            .stage-indicator {
                flex-direction: column;
                gap: 10px;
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
           <li><a href="${pageContext.request.contextPath}/User_Login" class="xl mk ${currentPage eq 'User_Login' ? 'active' : ''}">User Login</a></li>
           <li><a href="${pageContext.request.contextPath}/Company_Register" class="xl ${currentPage eq 'Company_Register' ? 'active' : ''}">Company Register</a></li>
           <li><a href="${pageContext.request.contextPath}/Company_Login" class="xl ${currentPage eq 'Company_Login' ? 'active' : ''}">Company Login</a></li>
           <li><a href="${pageContext.request.contextPath}/AdminLogin" class="xl ${currentPage eq 'Admin_Login' ? 'active' : ''}">Admin Login</a></li>
        </ul>
      </nav>
    </div>
  </div>
</header>
    <!-- Header -->
    <div class="header">
        <div class="header-content">
            <h1><i class="bi bi-box-arrow-in-right"></i> Welcome Back</h1>
            <p>Login to access your job search dashboard</p>
        </div>
    </div>

    <!-- Main Container -->
    <div class="formbold-main-wrapper">
        <div class="formbold-form-wrapper">

            <h2 class="header-title">User Login</h2>
            <p class="subtitle">
                <% if ("email".equals(stage)) { %>
                    Enter your email to receive a verification code
                <% } else { %>
                    Verify your identity to continue
                <% } %>
            </p>

            <!-- Stage Indicator -->
            <div class="stage-indicator">
                <div class="stage-step <%= "email".equals(stage) ? "active" : "completed" %>">
                    <div class="step-number"><span class="step-text">1</span></div>
                    <span>Email</span>
                </div>
                <div style="width: 40px; height: 2px; background: <%= "otp".equals(stage) ? "#4a90e2" : "#e0e0e0" %>;"></div>
                <div class="stage-step <%= "otp".equals(stage) ? "active" : "" %>">
                    <div class="step-number"><span class="step-text">2</span></div>
                    <span>Verify</span>
                </div>
            </div>

            <% if ("email".equals(stage)) { %>

                <!-- Stage 1: Enter Email -->


                <form method="post" action="SendSenderOTP" id="emailForm">
                    <div class="formbold-mb-3">
                        <label class="formbold-form-label" for="email">
                            <i class="bi bi-envelope"></i> Email Address
                        </label>
                        <input type="email" name="email" id="email"
                               class="formbold-form-input"
                               placeholder="your.email@example.com"
                               required>
                        <div class="help-text">
                            <i class="bi bi-info-circle"></i> Enter your registered email address
                        </div>
                    </div>

                    <button type="submit" class="formbold-btn" id="emailBtn">
                        <i class="bi bi-send"></i> Send OTP
                    </button>
                </form>

            <% } else if ("otp".equals(stage)) { %>

                <!-- Stage 2: Enter OTP + Password -->
                <a href="${pageContext.request.contextPath}/User_Login" class="back-link">
                    <i class="bi bi-arrow-left"></i> Change Email
                </a>

                <div class="info-box">
                    <i class="bi bi-shield-check"></i>
                    <strong>OTP Sent!</strong> Check your email inbox for the verification code.
                </div>

                <form method="post" action="VerifyUserLogin" id="otpForm">
                    <div class="formbold-mb-3">
                        <label class="formbold-form-label" for="email">
                            <i class="bi bi-envelope"></i> Email Address
                        </label>
                        <input type="email" name="email" id="email"
                               class="formbold-form-input"
                               value="<%= request.getAttribute("email") %>"
                               readonly>
                    </div>

                    <div class="formbold-mb-3">
                        <label class="formbold-form-label" for="otp">
                            <i class="bi bi-key"></i> One-Time Password (OTP)
                        </label>
                        <input type="text" name="otp" id="otp"
                               class="formbold-form-input"
                               placeholder="Enter 6-digit OTP"
                               maxlength="6"
                               pattern="[0-9]{6}"
                               required>
                        <div class="help-text">
                            <i class="bi bi-info-circle"></i> Enter the 6-digit code sent to your email
                        </div>
                    </div>

                    <div class="formbold-mb-3">
                        <label class="formbold-form-label" for="password">
                            <i class="bi bi-lock"></i> Password
                        </label>
                        <input type="password" name="password" id="password"
                               class="formbold-form-input"
                               placeholder="Enter your password"
                               required>
                        <div class="help-text">
                            <i class="bi bi-info-circle"></i> Enter your account password
                        </div>
                    </div>

                    <button type="submit" class="formbold-btn" id="loginBtn">
                        <i class="bi bi-box-arrow-in-right"></i> Login
                    </button>

                    <div class="resend-otp">
                        Didn't receive the code?
                        <button type="button" id="resendBtn" onclick="resendOTP()">
                            Resend OTP
                        </button>
                        <span id="countdown"></span>
                    </div>
                </form>

            <% } %>

            <div class="register-prompt">
                Don't have an account?
                <a href="${pageContext.request.contextPath}/User_Register">Register here</a>
            </div>
        </div>
    </div>

    <script>
        <% if (request.getAttribute("msg") != null) { %>
            window.onload = function() {
                showAlert("<%= request.getAttribute("msg") %>", 'error');
            };



        <% } %>

         <% if (request.getAttribute("suc") != null) { %>
                    window.onload = function() {
                        showAlert("<%= request.getAttribute("suc") %>", 'success');
                    };



                <% } %>

        // Show alert function
        function showAlert(message, type) {
            var iconClass = 'bi-exclamation-triangle-fill';
            if (type === 'success') iconClass = 'bi-check-circle-fill';
            else if (type === 'info') iconClass = 'bi-info-circle-fill';

            var alertDiv = document.createElement('div');
            alertDiv.className = 'alert alert-' + type;
            alertDiv.innerHTML = '<i class="bi ' + iconClass + '"></i><span>' + message + '</span>';

            var formWrapper = document.querySelector('.formbold-form-wrapper');
            formWrapper.insertBefore(alertDiv, formWrapper.firstChild);

            setTimeout(function () {
                alertDiv.style.transition = 'opacity 0.5s';
                alertDiv.style.opacity = '0';
                setTimeout(function () { alertDiv.remove(); }, 500);
            }, 5000);
        }

        // Email form submission
        var emailForm = document.getElementById('emailForm');
        if (emailForm) {
            emailForm.addEventListener('submit', function() {
                var btn = document.getElementById('emailBtn');
                btn.disabled = true;
                btn.innerHTML = '<i class="bi bi-hourglass-split"></i> Sending OTP...';
            });
        }

        // OTP form submission
        var otpForm = document.getElementById('otpForm');
        if (otpForm) {
            otpForm.addEventListener('submit', function() {
                var btn = document.getElementById('loginBtn');
                btn.disabled = true;
                btn.innerHTML = '<i class="bi bi-hourglass-split"></i> Logging In...';
            });

            // Auto-format OTP input (only numbers)
            var otpInput = document.getElementById('otp');
            otpInput.addEventListener('input', function() {
                this.value = this.value.replace(/\D/g, '');
            });
        }

        // Resend OTP functionality with countdown
        var countdown = 60;
        var countdownInterval;

        function startCountdown() {
            var resendBtn = document.getElementById('resendBtn');
            var countdownSpan = document.getElementById('countdown');

            resendBtn.disabled = true;
            countdown = 60;

            countdownInterval = setInterval(function() {
                countdown--;
                countdownSpan.textContent = ' (Wait ' + countdown + 's)';

                if (countdown <= 0) {
                    clearInterval(countdownInterval);
                    resendBtn.disabled = false;
                    countdownSpan.textContent = '';
                }
            }, 1000);
        }

        function resendOTP() {
            var email = document.querySelector('input[name="email"]').value;

            // Create form data
            var formData = new FormData();
            formData.append('email', email);

            // Send request
            fetch('SendSenderOTP', {
                method: 'POST',
                body: formData
            })
            .then(function(response) {
                return response.text();
            })
            .then(function(data) {
                showAlert('OTP resent successfully! Check your email.', 'success');
                startCountdown();
            })
            .catch(function(error) {
                showAlert('Failed to resend OTP. Please try again.', 'error');
            });
        }

        // Start countdown automatically on OTP page
        <% if ("otp".equals(stage)) { %>
            window.onload = function() {
                startCountdown();

                <% if (request.getAttribute("msg") != null) { %>
                    showAlert("<%= request.getAttribute("msg") %>", "error");
                <% } %>


            };
        <% } %>

        // Email validation
        var emailInput = document.getElementById('email');
        if (emailInput && !emailInput.hasAttribute('readonly')) {
            emailInput.addEventListener('blur', function() {
                var email = this.value;
                var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

                if (email && !emailRegex.test(email)) {
                    this.style.borderColor = '#dc3545';
                    showAlert('Please enter a valid email address', 'error');
                } else {
                    this.style.borderColor = '#d0d5dd';
                }
            });
        }
    </script>

</body>
</html>
