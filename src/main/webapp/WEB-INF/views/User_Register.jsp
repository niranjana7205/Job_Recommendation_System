<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration - JobMatch</title>
    <script src="${pageContext.request.contextPath}/js/location.js"></script>
    <script src="https://api.tomtom.com/maps-sdk-for-web/cdn/5.x/5.64.0/services/services-web.min.js"></script>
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

        .container1 {
            max-width: 900px;
            margin: -30px auto 40px;
            padding: 0 20px;
        }

        .form-wrapper {
            background: white;
            border-radius: 12px;
            padding: 40px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }

        .section-header {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 25px;
            margin-top: 10px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f2f4f7;
        }

        .section-header i {
            color: #4a90e2;
            font-size: 24px;
        }

        .section-header h2 {
            font-size: 20px;
            font-weight: 600;
            color: #1a1a1a;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #333;
            font-size: 14px;
        }

        label .required {
            color: #dc3545;
            margin-left: 3px;
        }

        label .optional {
            color: #999;
            font-weight: 400;
            font-size: 13px;
            margin-left: 5px;
        }

        input[type="text"],
        input[type="email"],
        input[type="number"],
        input[type="password"],
        input[type="date"],
        input[type="file"],
        select,
        textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #d0d5dd;
            border-radius: 6px;
            font-size: 14px;
            font-family: 'Inter', Arial, sans-serif;
            background-color: #fff;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="number"]:focus,
        input[type="password"]:focus,
        input[type="date"]:focus,
        select:focus,
        textarea:focus {
            outline: none;
            border-color: #4a90e2;
            box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.1);
        }

        textarea {
            resize: vertical;
            min-height: 100px;
        }

        select {
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%23333' d='M6 9L1 4h10z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 15px center;
            padding-right: 40px;
        }

        input[type="file"] {
            padding: 10px;
            cursor: pointer;
        }

        input[type="file"]::file-selector-button {
            background-color: #f2f4f7;
            color: #4a90e2;
            border: 1px solid #d0d5dd;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 500;
            margin-right: 10px;
            transition: all 0.3s ease;
        }

        input[type="file"]::file-selector-button:hover {
            background-color: #4a90e2;
            color: white;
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

        .submit-section {
            margin-top: 40px;
            padding-top: 30px;
            border-top: 2px solid #f2f4f7;
            display: flex;
            gap: 15px;
            justify-content: flex-end;
        }

        .btn-submit {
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
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(74, 144, 226, 0.4);
        }

        .btn-submit:disabled {
            opacity: 0.7;
            cursor: not-allowed;
            transform: none;
        }

        .alert {
            padding: 15px 20px;
            border-radius: 6px;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 14px;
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

        .alert i {
            font-size: 20px;
        }

        /* Profile Image Preview */
        .profile-preview {
            text-align: center;
            margin-top: 15px;
            display: none;
        }

        .profile-preview img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid #4a90e2;
            box-shadow: 0 4px 15px rgba(74, 144, 226, 0.2);
        }

        .file-info {
            margin-top: 8px;
            font-size: 12px;
            color: #666;
        }

        /* Password strength indicator */
        .password-strength {
            margin-top: 8px;
            font-size: 12px;
        }

        .strength-bar {
            height: 4px;
            background: #e0e0e0;
            border-radius: 2px;
            margin-top: 5px;
            overflow: hidden;
        }

        .strength-fill {
            height: 100%;
            width: 0%;
            transition: all 0.3s ease;
        }

        .strength-weak { background: #dc3545; width: 33%; }
        .strength-medium { background: #ffa500; width: 66%; }
        .strength-strong { background: #28a745; width: 100%; }

        .login-prompt {
            text-align: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 2px solid #f2f4f7;
            font-size: 14px;
            color: #666;
        }

        .login-prompt a {
            color: #4a90e2;
            text-decoration: none;
            font-weight: 600;
            margin-left: 5px;
        }

        .login-prompt a:hover {
            text-decoration: underline;
        }

        /* Features Box */
        .features-box {
            background: linear-gradient(135deg, #f0f7ff 0%, #e8f4ff 100%);
            border: 1px solid #d0e7ff;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 30px;
        }

        .features-box h3 {
            font-size: 16px;
            color: #1a1a1a;
            margin-bottom: 12px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .features-box h3 i {
            color: #4a90e2;
        }

        .features-box ul {
            list-style: none;
            padding: 0;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }

        .features-box li {
            font-size: 13px;
            color: #555;
            padding-left: 25px;
            position: relative;
        }

        .features-box li::before {
            content: "✓";
            position: absolute;
            left: 0;
            color: #4a90e2;
            font-weight: bold;
            font-size: 16px;
        }

        @media (max-width: 768px) {
            .form-wrapper {
                padding: 25px 20px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .submit-section {
                flex-direction: column;
            }

            .btn-submit {
                width: 100%;
            }

            .features-box ul {
                grid-template-columns: 1fr;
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
           <li><a href="${pageContext.request.contextPath}/User_Register" class="xl mk ${currentPage eq 'User_Register' ? 'active' : ''}">User Register</a></li>
           <li><a href="${pageContext.request.contextPath}/User_Login" class="xl ${currentPage eq 'User_Login' ? 'active' : ''}">User Login</a></li>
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
            <h1><i class="bi bi-person-plus-fill"></i> Create Your Account</h1>
            <p>Join thousands of job seekers finding their dream careers</p>
        </div>
    </div>

    <!-- Main Container -->
    <div class="container1" id="mainContainer">
        <div class="form-wrapper">



            <form action="UserRegister" method="post" enctype="multipart/form-data" id="registrationForm">

                <!-- Personal Information -->
                <div class="section-header">
                    <i class="bi bi-person-fill"></i>
                    <h2>Personal Information</h2>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="fullname">Full Name <span class="required">*</span></label>
                        <input type="text" id="fullname" name="fullname" placeholder="Enter your full name" required>
                        <div class="help-text"><i class="bi bi-info-circle"></i> Enter your name as per official documents</div>
                    </div>

                    <div class="form-group">
                        <label for="Dob">Date of Birth <span class="required">*</span></label>
                        <input type="date" id="Dob" name="Dob" required>
                        <div class="help-text"><i class="bi bi-info-circle"></i> Must be 18 years or older</div>
                    </div>
                </div>

                <!-- Contact Information -->
                <div class="section-header">
                    <i class="bi bi-envelope-fill"></i>
                    <h2>Contact Information</h2>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="email">Email Address <span class="required">*</span></label>
                        <input type="email" id="email" name="email" placeholder="your.email@example.com" required>
                        <div class="help-text"><i class="bi bi-info-circle"></i> We'll send job alerts to this email</div>
                    </div>

                    <div class="form-group">
                        <label for="Mobile">Mobile Number <span class="required">*</span></label>
                        <input type="number" id="Mobile" name="Mobile" placeholder="10-digit mobile number" required>
                        <div class="help-text"><i class="bi bi-info-circle"></i> Recruiters will contact you here</div>
                    </div>
                </div>

                <div class="form-group">
                    <label for="loc1">Current Location <span class="required">*</span></label>
                    <input type="text" id="loc1" name="Address" placeholder="Enter your city/location" required>
                    <input type="hidden" name="lat" id="lat">
                    <input type="hidden" name="lan" id="lan">
                    <div class="help-text"><i class="bi bi-info-circle"></i> This helps us recommend nearby jobs</div>
                </div>

                <!-- Account Security -->
                <div class="section-header">
                    <i class="bi bi-shield-lock-fill"></i>
                    <h2>Account Security</h2>
                </div>

                <div class="form-group">
                    <label for="password">Password <span class="required">*</span></label>
                    <input type="password" id="password" name="password" placeholder="Create a strong password" required>
                    <div class="password-strength">
                        <div class="strength-bar">
                            <div class="strength-fill" id="strengthFill"></div>
                        </div>
                        <span id="strengthText" class="help-text">Use 8+ characters with mix of letters, numbers & symbols</span>
                    </div>
                </div>

                <!-- Profile Picture -->
                <div class="section-header">
                    <i class="bi bi-image-fill"></i>
                    <h2>Profile Picture</h2>
                </div>

                <div class="form-group">
                    <label for="profileImage">Upload Profile Photo <span class="required">*</span></label>
                    <input type="file" id="profileImage" name="profileImage" accept="image/*" required>
                    <div class="help-text"><i class="bi bi-info-circle"></i> Upload a professional photo (JPG, PNG - Max 5MB)</div>
                    <div class="profile-preview" id="imagePreview">
                        <img id="previewImg" src="" alt="Profile Preview">
                        <p class="file-info" id="fileName"></p>
                    </div>
                </div>

                <!-- Submit Section -->
                <div class="submit-section">
                    <button type="submit" class="btn-submit" id="submitBtn">
                        <i class="bi bi-check-circle"></i> Create Account
                    </button>
                </div>

            </form>

            <div class="login-prompt">
                Already have an account?
                <a href="${pageContext.request.contextPath}/User_Login">Login here</a>
            </div>
        </div>
    </div>

    <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyBOU-GKNx-YL5o-b8cvlqgyn0rso6iQtUk&callback=showlocation" type="text/javascript"></script>

    <script>
        // Alert message from server
        <% if (request.getAttribute("msg") != null) { %>
            window.onload = function() {
                showAlert("<%= request.getAttribute("msg") %>", "success");
            };
        <% } %>

        // Show alert function
        function showAlert(message, type) {
            var iconClass = (type === 'success') ? 'bi-check-circle-fill' : 'bi-exclamation-triangle-fill';
            var alertDiv = document.createElement('div');
            alertDiv.className = 'alert alert-' + type;
            alertDiv.innerHTML = '<i class="bi ' + iconClass + '"></i><span>' + message + '</span>';

            var container = document.getElementById('mainContainer');
            container.insertBefore(alertDiv, container.firstChild);

            setTimeout(function () {
                alertDiv.style.transition = 'opacity 0.5s';
                alertDiv.style.opacity = '0';
                setTimeout(function () { alertDiv.remove(); }, 500);
            }, 4000);
        }

        // Password strength checker
        var passwordInput = document.getElementById('password');
        var strengthFill = document.getElementById('strengthFill');
        var strengthText = document.getElementById('strengthText');

        passwordInput.addEventListener('input', function() {
            var password = this.value;
            var strength = 0;

            if (password.length >= 8) strength++;
            if (password.match(/[a-z]/) && password.match(/[A-Z]/)) strength++;
            if (password.match(/[0-9]/)) strength++;
            if (password.match(/[^a-zA-Z0-9]/)) strength++;

            strengthFill.className = 'strength-fill';

            if (strength === 0) {
                strengthText.innerHTML = '<i class="bi bi-info-circle"></i> Use 8+ characters with mix of letters, numbers & symbols';
                strengthText.style.color = '#666';
            } else if (strength <= 2) {
                strengthFill.classList.add('strength-weak');
                strengthText.innerHTML = '<i class="bi bi-exclamation-circle"></i> Weak password - Add more characters';
                strengthText.style.color = '#dc3545';
            } else if (strength === 3) {
                strengthFill.classList.add('strength-medium');
                strengthText.innerHTML = '<i class="bi bi-info-circle"></i> Medium strength - Almost there!';
                strengthText.style.color = '#ffa500';
            } else {
                strengthFill.classList.add('strength-strong');
                strengthText.innerHTML = '<i class="bi bi-check-circle"></i> Strong password!';
                strengthText.style.color = '#28a745';
            }
        });

        // Image preview
        var fileInput = document.getElementById('profileImage');
        var imagePreview = document.getElementById('imagePreview');
        var previewImg = document.getElementById('previewImg');
        var fileName = document.getElementById('fileName');

        fileInput.addEventListener('change', function(e) {
            var file = e.target.files[0];

            if (file) {
                if (file.size > 5 * 1024 * 1024) {
                    alert('File size should not exceed 5MB');
                    this.value = '';
                    return;
                }

                if (!file.type.match('image.*')) {
                    alert('Please upload an image file');
                    this.value = '';
                    return;
                }

                var reader = new FileReader();

                reader.onload = function(e) {
                    previewImg.src = e.target.result;
                    imagePreview.style.display = 'block';
                    fileName.textContent = file.name;
                }

                reader.readAsDataURL(file);
            }
        });

        // Form submission with loading state
        var form = document.getElementById('registrationForm');
        var submitBtn = document.getElementById('submitBtn');

        form.addEventListener('submit', function(e) {
            // Validate mobile number
            var mobile = document.getElementById('Mobile').value;
            if (mobile.length !== 10) {
                alert('Mobile number must be exactly 10 digits');
                e.preventDefault();
                return false;
            }

            // Validate age (18+)
            var dob = new Date(document.getElementById('Dob').value);
            var today = new Date();
            var age = today.getFullYear() - dob.getFullYear();
            var monthDiff = today.getMonth() - dob.getMonth();

            if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < dob.getDate())) {
                age--;
            }

            if (age < 18) {
                alert('You must be at least 18 years old to register');
                e.preventDefault();
                return false;
            }

            submitBtn.disabled = true;
            submitBtn.innerHTML = '<i class="bi bi-hourglass-split"></i> Creating Account...';
        });

        // Mobile number validation
        var mobileInput = document.getElementById('Mobile');
        mobileInput.addEventListener('input', function() {
            this.value = this.value.replace(/\D/g, '');
            if (this.value.length > 10) {
                this.value = this.value.slice(0, 10);
            }
        });

        // Email validation
        var emailInput = document.getElementById('email');
        emailInput.addEventListener('blur', function() {
            var email = this.value;
            var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (email && !emailRegex.test(email)) {
                this.style.borderColor = '#dc3545';
            } else {
                this.style.borderColor = '#d0d5dd';
            }
        });

        // Set max date for DOB (18 years ago)
        var dobInput = document.getElementById('Dob');
        var maxDate = new Date();
        maxDate.setFullYear(maxDate.getFullYear() - 18);
        dobInput.setAttribute('max', maxDate.toISOString().split('T')[0]);
    </script>

</body>
</html>
