<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Profile</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="icon" href="favicon.ico">
    <link href="assets/css/nav.css" rel="stylesheet">

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Inter', Arial, sans-serif;
            background-color: #f2f4f7;
            color: #333;
            line-height: 1.6;
        }

        .profile-header {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            padding: 40px 0 40px;
            margin-bottom: 30px;
            padding-top: 150px;
        }

        .profile-header-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            color: white;
        }

        .profile-header h1 { font-size: 28px; font-weight: 600; margin-bottom: 8px; }
        .profile-header p { font-size: 14px; opacity: 0.9; }

        .main-wrapper { max-width: 1200px; margin: 0 auto; padding: 0 20px 40px; }

        /* Alert Toast */
        .toast-container {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 9999;
        }

        .toast {
            min-width: 280px;
            padding: 16px 20px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.15);
            animation: slideIn 0.3s ease;
            margin-bottom: 10px;
        }

        .toast.success { background: #d4edda; color: #155724; border-left: 4px solid #28a745; }
        .toast.error   { background: #f8d7da; color: #721c24; border-left: 4px solid #dc3545; }

        @keyframes slideIn {
            from { transform: translateX(100px); opacity: 0; }
            to   { transform: translateX(0); opacity: 1; }
        }

        /* Personal Section */
        .personal-section {
            background-color: white;
            border-radius: 8px;
            padding: 30px;
            margin-bottom: 20px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.08);
            border: 1px solid #e4e7ec;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f2f4f7;
        }

        .section-header h2 { font-size: 20px; font-weight: 600; color: #1a1a1a; }

        .profile-grid { display: grid; grid-template-columns: 180px 1fr; gap: 30px; align-items: start; }
        .profile-image-section { text-align: center; }

        .profile-img {
            width: 150px; height: 150px;
            border-radius: 50%; object-fit: cover;
            border: 4px solid #f2f4f7; margin-bottom: 15px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .custom-file-upload {
            display: inline-block; cursor: pointer;
            color: #4a90e2; font-weight: 500; font-size: 13px;
            padding: 8px 16px; border: 1px solid #4a90e2; border-radius: 4px;
            transition: all 0.3s ease;
        }

        .custom-file-upload:hover { background-color: #4a90e2; color: white; }
        .custom-file-upload input { display: none; }

        .profile-details { display: flex; flex-direction: column; gap: 20px; }

        .detail-row { display: grid; grid-template-columns: 180px 1fr; gap: 15px; align-items: center; }
        .detail-label { font-weight: 500; color: #666; font-size: 14px; }
        .detail-input-wrapper { display: flex; align-items: center; gap: 10px; }

        .field-input {
            flex: 1; padding: 10px 14px; border-radius: 4px;
            border: 1px solid #d0d5dd; font-size: 14px;
            background-color: #f9fafb; transition: all 0.3s ease;
        }

        .field-input:focus {
            outline: none; border-color: #4a90e2;
            background-color: white; box-shadow: 0 0 0 3px rgba(74,144,226,0.1);
        }

        .field-input:read-only { background-color: #f2f4f7; color: #999; cursor: not-allowed; }

        .resume-link { color: #4a90e2; text-decoration: none; font-weight: 500; font-size: 14px; }
        .resume-link:hover { text-decoration: underline; }

        .update-btn {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            color: white; padding: 12px 30px; border-radius: 4px;
            border: none; cursor: pointer; font-size: 15px; font-weight: 600;
            margin-top: 10px; transition: all 0.3s ease;
            box-shadow: 0 2px 4px rgba(74,144,226,0.3);
        }

        .update-btn:hover { transform: translateY(-1px); box-shadow: 0 4px 8px rgba(74,144,226,0.4); }

        /* Tabbed Content */
        .tabbed-content {
            background-color: white; border-radius: 8px; overflow: hidden;
            box-shadow: 0 1px 3px rgba(0,0,0,0.08); border: 1px solid #e4e7ec;
        }

        .tabs-navigation {
            display: flex;
            background-color: #f9fafb;
            border-bottom: 1px solid #e4e7ec;
            overflow-x: auto;
        }

        .tab-item {
            flex: 1; min-width: 120px;
            padding: 18px 20px; text-align: center; cursor: pointer;
            font-weight: 500; color: #666; font-size: 15px;
            border-bottom: 3px solid transparent;
            transition: all 0.3s ease; background-color: transparent; border: none;
            white-space: nowrap;
        }

        .tab-item:hover { background-color: #f2f4f7; color: #4a90e2; }
        .tab-item.active { color: #4a90e2; border-bottom: 3px solid #4a90e2; background-color: white; }

        .tab-content { padding: 30px; }
        .form { display: none; }
        .form.active { display: block; }

        .form h2 {
            font-size: 20px; font-weight: 600; color: #1a1a1a;
            margin-bottom: 25px; padding-bottom: 12px;
            border-bottom: 2px solid #f2f4f7;
        }

        /* Cards */
        .education-block, .experience-block, .skill-block, .project-block {
            background-color: #f9fafb;
            padding: 20px; border-radius: 8px;
            margin-bottom: 20px; border: 1px solid #e4e7ec;
            position: relative;
        }

        input[type="text"], input[type="number"], input[type="date"],
        input[type="url"], textarea, select {
            display: block; width: 100%; margin-bottom: 15px;
            padding: 11px 14px; border-radius: 4px; border: 1px solid #d0d5dd;
            font-size: 14px; font-family: 'Inter', Arial, sans-serif;
            background-color: white; transition: all 0.3s ease;
        }

        input:focus, textarea:focus, select:focus {
            outline: none; border-color: #4a90e2;
            box-shadow: 0 0 0 3px rgba(74,144,226,0.1);
        }

        textarea { min-height: 100px; resize: vertical; }

        button { cursor: pointer; font-size: 14px; font-weight: 500; transition: all 0.3s ease; }

        .add-more-btn {
            background-color: white; color: #4a90e2;
            border: 1px dashed #4a90e2; padding: 12px 24px; border-radius: 4px;
        }

        .add-more-btn:hover { background-color: #f0f7ff; border-style: solid; }

        /* Remove Button */
        .remove-btn {
            background-color: #fff0f0; color: #dc3545;
            border: 1px solid #f5c6cb;
            padding: 8px 16px; border-radius: 4px; font-size: 13px;
            display: flex; align-items: center; gap: 6px;
            transition: all 0.3s ease;
        }

        .remove-btn:hover { background-color: #dc3545; color: white; border-color: #dc3545; }

        .remove-btn.loading { opacity: 0.6; pointer-events: none; }

        .btn-row {
            display: flex; justify-content: space-between;
            align-items: center; margin-top: 5px;
        }

        .submit-btn {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            color: white; padding: 12px 30px; border: none; border-radius: 4px;
            font-size: 15px; font-weight: 600; margin-top: 10px;
            box-shadow: 0 2px 4px rgba(74,144,226,0.3);
        }

        .submit-btn:hover { transform: translateY(-1px); box-shadow: 0 4px 8px rgba(74,144,226,0.4); }

        /* Tech stack tags */
        .tech-tags-preview { display: flex; flex-wrap: wrap; gap: 6px; margin-bottom: 10px; }

        .tech-tag {
            background: #e3f0ff; color: #4a90e2;
            padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: 500;
        }

        /* Grid layout for project fields */
        .form-grid-2 {
            display: grid; grid-template-columns: 1fr 1fr; gap: 0 20px;
        }

        /* Project status badge */
        .status-chip {
            display: inline-block; padding: 3px 10px; border-radius: 12px;
            font-size: 12px; font-weight: 600;
        }

        .status-completed { background: #e8f5e9; color: #28a745; }
        .status-inprogress { background: #fff3e0; color: #ff9800; }
        .status-ongoing { background: #e3f2fd; color: #4a90e2; }

        /* Empty State */
        .empty-state {
            text-align: center; padding: 40px;
            color: #999; border: 2px dashed #e0e0e0;
            border-radius: 8px; margin-bottom: 20px;
        }

        .empty-state i { font-size: 48px; display: block; margin-bottom: 10px; }

        hr { margin: 20px 0; border: 0; border-top: 1px solid #e4e7ec; }

        /* Responsive */
        @media (max-width: 768px) {
            .profile-grid { grid-template-columns: 1fr; }
            .detail-row { grid-template-columns: 1fr; gap: 8px; }
            .form-grid-2 { grid-template-columns: 1fr; }
            .tabs-navigation { flex-wrap: wrap; }
        }

        .wo\/4 { width: 55%; }
    </style>
</head>
<body>

<!-- ===== Header ===== -->
<header class="g s r vd ya cj"
    :class="{ 'hh sm _k dj bl ll' : stickyMenu }"
    @scroll.window="stickyMenu = (window.pageYOffset > 20) ? true : false">
    <div class="bb ze ki xn 2xl:ud-px-0 oo wf yf i">
        <div class="vd to/4 tc wf yf">
            <div class="logo-section">
                <div class="logo-icon"><i class="bi bi-stripe"></i></div>
                <span class="logo-text">Skill Gap</span>
            </div>
            <button class="po rc" @click="navigationOpen = !navigationOpen">
                <span class="rc i pf re pd">
                    <span class="du-block h q vd yc">
                        <span class="rc i r s eh um tg te rd eb ml jl dl" :class="{ 'ue el': !navigationOpen }"></span>
                        <span class="rc i r s eh um tg te rd eb ml jl fl" :class="{ 'ue qr': !navigationOpen }"></span>
                        <span class="rc i r s eh um tg te rd eb ml jl gl" :class="{ 'ue hl': !navigationOpen }"></span>
                    </span>
                </span>
            </button>
        </div>
        <div class="vd wo/4 sd qo f ho oo wf yf" :class="{ 'd hh rm sr td ud qg ug jc yh': navigationOpen }">
            <nav>
                <ul class="tc _o sf yo cg ep">
                    <li><a href="${pageContext.request.contextPath}/UserHome" class="xl">Home</a></li>
                    <li><a href="${pageContext.request.contextPath}/UpdateProfile" class="xl mk">Update Profile</a></li>
                    <li><a href="${pageContext.request.contextPath}/viewJobs" class="xl">Job Details</a></li>
                    <li><a href="${pageContext.request.contextPath}/ApplicationStatus" class="xl">Application Status</a></li>
                    <li><a href="${pageContext.request.contextPath}/User_Chat_Requests" class="xl">Chat</a></li>
                    <li><a href="${pageContext.request.contextPath}/" class="xl">Logout</a></li>
                </ul>
            </nav>
        </div>
    </div>
</header>

<!-- Toast Container -->
<div class="toast-container" id="toastContainer"></div>

<!-- Header -->
<div class="profile-header">
    <div class="profile-header-content">
        <h1>Update Your Profile</h1>
        <p>Keep your profile up to date to get better job recommendations</p>
    </div>
</div>

<!-- Main Wrapper -->
<div class="main-wrapper">

    <!-- Personal Details Form -->
    <form id="personalForm" action="updatePersonalDetails" method="post" enctype="multipart/form-data">
        <div class="personal-section">
            <div class="section-header">
                <h2><i class="bi bi-person-circle"></i> Personal Details</h2>
            </div>
            <div class="profile-grid">
                <div class="profile-image-section">
                    <c:choose>
                        <c:when test="${user.profileImage != null}">
                            <img src="data:image/jpeg;base64,${user.imageBase64}" alt="Profile" class="profile-img">
                        </c:when>
                        <c:otherwise>
                            <img src="/images/default-user.png" alt="Profile" class="profile-img">
                        </c:otherwise>
                    </c:choose>
                    <label class="custom-file-upload">
                        <input type="file" name="profileImage" accept="image/*">
                        <i class="bi bi-camera"></i> Change Photo
                    </label>
                </div>

                <div class="profile-details">
                    <div class="detail-row">
                        <label class="detail-label">Full Name</label>
                        <input type="text" name="fullName" value="${user.fullname}" class="field-input" placeholder="Enter your full name">
                    </div>
                    <div class="detail-row">
                        <label class="detail-label">Email Address</label>
                        <input type="email" name="email" value="${user.email}" class="field-input" readonly>
                    </div>
                    <div class="detail-row">
                        <label class="detail-label">Mobile Number</label>
                        <input type="text" name="mobile" value="${user.mobile}" class="field-input" placeholder="+91 XXXXXXXXXX">
                    </div>
                    <div class="detail-row">
                        <label class="detail-label">Current Location</label>
                        <input type="text" name="location" value="${user.address}" class="field-input" placeholder="City, State">
                    </div>
                    <div class="detail-row">
                        <label class="detail-label">Expected Salary (LPA)</label>
                        <input type="number" name="desiredSalary" value="${user.desiredSalary}" class="field-input" placeholder="In LPA">
                    </div>
                    <div class="detail-row">
                        <label class="detail-label">Resume</label>
                        <div class="detail-input-wrapper" style="flex-wrap:wrap; gap:10px;">
                            <c:choose>
                                <c:when test="${user.resume != null}">
                                    <a href="${pageContext.request.contextPath}/viewResume/${user.id}"
                                       target="_blank"
                                       class="resume-link"
                                       style="display:inline-flex; align-items:center; gap:6px; padding:8px 14px; border:1px solid #4a90e2; border-radius:4px;">
                                        <i class="bi bi-eye"></i> View Resume
                                    </a>
                                    <a href="${pageContext.request.contextPath}/downloadResume/${user.id}"
                                       class="resume-link"
                                       style="display:inline-flex; align-items:center; gap:6px; padding:8px 14px; border:1px solid #28a745; border-radius:4px; color:#28a745;">
                                        <i class="bi bi-download"></i> Download
                                    </a>
                                </c:when>
                                <c:otherwise>
                                    <span style="color:#999; font-size:13px;">
                                        <i class="bi bi-info-circle"></i> No resume uploaded yet
                                    </span>
                                </c:otherwise>
                            </c:choose>
                            <div style="width:100%; margin-top:5px;">
                                <label style="font-size:13px; color:#666; display:block; margin-bottom:5px;">
                                    Upload New Resume (PDF, DOC, DOCX)
                                </label>
                                <input type="file" name="resume" accept=".pdf,.doc,.docx"
                                       style="display:block; width:auto; margin-bottom:0; padding:6px;">
                            </div>
                        </div>
                    </div>
                    <div class="detail-row">
                        <div></div>
                        <button type="submit" class="update-btn">
                            <i class="bi bi-check-circle"></i> Save Changes
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <!-- Tabbed Sections -->
    <div class="tabbed-content">
        <div class="tabs-navigation">
            <div class="tab-item active" onclick="showForm('educationForm', this)">
                <i class="bi bi-mortarboard"></i> Education
            </div>
            <div class="tab-item" onclick="showForm('experienceForm', this)">
                <i class="bi bi-briefcase"></i> Experience
            </div>
            <div class="tab-item" onclick="showForm('skillsForm', this)">
                <i class="bi bi-star"></i> Skills
            </div>
            <div class="tab-item" onclick="showForm('projectsForm', this)">
                <i class="bi bi-kanban"></i> Projects
            </div>
        </div>

        <div class="tab-content">

            <!-- ======== EDUCATION ======== -->
            <form id="educationForm" class="form active" action="updateEducation" method="post">
                <h2><i class="bi bi-mortarboard"></i> Education Details</h2>

                <div id="educationContainer">
                    <c:choose>
                        <c:when test="${not empty educations}">
                            <c:forEach var="edu" items="${educations}">
                                <div class="education-block" id="edu-block-${edu.id}">
                                    <input type="text" name="degree[]" value="${edu.degree}" placeholder="Degree (e.g., B.Tech, MBA)" required>
                                    <input type="text" name="specialization[]" value="${edu.specialization}" placeholder="Specialization / Stream" required>
                                    <input type="text" name="college[]" value="${edu.institute}" placeholder="College / University Name" required>
                                    <input type="text" name="year[]" value="${edu.yearOfPassing}" placeholder="Year of Passing" required>
                                    <input type="text" name="percentage[]" value="${edu.percentage}" placeholder="Percentage / CGPA" required>
                                    <div class="btn-row">
                                        <span></span>
                                        <button type="button" class="remove-btn"
                                            onclick="deleteRecord('education', ${edu.id}, 'edu-block-${edu.id}', this)">
                                            <i class="bi bi-trash"></i> Remove
                                        </button>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-state">
                                <i class="bi bi-mortarboard"></i>
                                <p>No education details added yet.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <button type="button" class="add-more-btn" onclick="addEducation()">
                    <i class="bi bi-plus-circle"></i> Add Education
                </button>
                <br><br>
                <button type="submit" class="submit-btn">
                    <i class="bi bi-save"></i> Save Education
                </button>
            </form>

            <!-- ======== EXPERIENCE ======== -->
            <form id="experienceForm" class="form" action="updateExperience" method="post">
                <h2><i class="bi bi-briefcase"></i> Work Experience</h2>

                <div id="experienceContainer">
                    <c:choose>
                        <c:when test="${not empty experiences}">
                            <c:forEach var="exp" items="${experiences}">
                                <div class="experience-block" id="exp-block-${exp.id}">
                                    <input type="text" name="companyName[]" value="${exp.companyName}" placeholder="Company Name" required>
                                    <input type="text" name="role[]" value="${exp.role}" placeholder="Job Title / Designation" required>
                                    <div class="form-grid-2">
                                        <input type="date" name="startDate[]" value="${exp.startDate}" required>
                                        <input type="date" name="endDate[]" value="${exp.endDate}">
                                    </div>
                                    <textarea name="description[]" placeholder="Brief description of your role">${exp.description}</textarea>
                                    <div class="btn-row">
                                        <span></span>
                                        <button type="button" class="remove-btn"
                                            onclick="deleteRecord('experience', ${exp.id}, 'exp-block-${exp.id}', this)">
                                            <i class="bi bi-trash"></i> Remove
                                        </button>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-state">
                                <i class="bi bi-briefcase"></i>
                                <p>No experience added yet.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <button type="button" class="add-more-btn" onclick="addExperience()">
                    <i class="bi bi-plus-circle"></i> Add Experience
                </button>
                <br><br>
                <button type="submit" class="submit-btn">
                    <i class="bi bi-save"></i> Save Experience
                </button>
            </form>

            <!-- ======== SKILLS ======== -->
            <form id="skillsForm" class="form" action="updateSkills" method="post">
                <h2><i class="bi bi-star"></i> Skills & Expertise</h2>

                <div id="skillsContainer">
                    <c:choose>
                        <c:when test="${not empty skills}">
                            <c:forEach var="skill" items="${skills}">
                                <div class="skill-block" id="skill-block-${skill.id}">
                                    <div class="form-grid-2">
                                        <input type="text" name="skillName[]" value="${skill.skillsName}" placeholder="Skill Name (e.g., Java, Python)" required>
                                        <input type="number" name="skillExp[]" value="${skill.skillExperience}" placeholder="Years of Experience" min="0" step="0.5" required>
                                    </div>
                                    <div class="btn-row">
                                        <span></span>
                                        <button type="button" class="remove-btn"
                                            onclick="deleteRecord('skill', ${skill.id}, 'skill-block-${skill.id}', this)">
                                            <i class="bi bi-trash"></i> Remove
                                        </button>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-state">
                                <i class="bi bi-star"></i>
                                <p>No skills added yet.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <button type="button" class="add-more-btn" onclick="addSkill()">
                    <i class="bi bi-plus-circle"></i> Add Skill
                </button>
                <br><br>
                <button type="submit" class="submit-btn">
                    <i class="bi bi-save"></i> Save Skills
                </button>
            </form>

            <!-- ======== PROJECTS ======== -->
            <form id="projectsForm" class="form" action="addProject" method="post">
                <h2><i class="bi bi-kanban"></i> Projects</h2>

                <!-- Existing Projects (display only, each with delete) -->
                <c:if test="${not empty projects}">
                    <h3 style="font-size:16px; color:#555; margin-bottom:15px; font-weight:600;">
                        Existing Projects
                    </h3>
                    <c:forEach var="proj" items="${projects}">
                        <div class="project-block" id="proj-block-${proj.id}">
                            <div style="display:flex; justify-content:space-between; align-items:flex-start; margin-bottom:12px;">
                                <div>
                                    <strong style="font-size:16px;">${proj.projectTitle}</strong>
                                    <c:choose>
                                        <c:when test="${proj.projectStatus == 'Completed'}">
                                            <span class="status-chip status-completed">${proj.projectStatus}</span>
                                        </c:when>
                                        <c:when test="${proj.projectStatus == 'In Progress'}">
                                            <span class="status-chip status-inprogress">${proj.projectStatus}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-chip status-ongoing">${proj.projectStatus}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <button type="button" class="remove-btn"
                                    onclick="deleteRecord('project', ${proj.id}, 'proj-block-${proj.id}', this)">
                                    <i class="bi bi-trash"></i> Remove
                                </button>
                            </div>

                            <p style="font-size:13px; color:#666; margin-bottom:10px;">${proj.projectDescription}</p>

                            <div class="tech-tags-preview">
                                <c:forEach var="tech" items="${proj.techStack.split(',')}">
                                    <span class="tech-tag"><i class="bi bi-code-slash"></i> ${tech.trim()}</span>
                                </c:forEach>
                            </div>

                            <div style="display:flex; gap:15px; font-size:13px; color:#888; flex-wrap:wrap;">
                                <span><i class="bi bi-calendar3"></i> ${proj.startDate} → ${proj.endDate}</span>
                                <c:if test="${not empty proj.githubLink}">
                                    <a href="${proj.githubLink}" target="_blank" style="color:#4a90e2;">
                                        <i class="bi bi-github"></i> GitHub
                                    </a>
                                </c:if>
                                <c:if test="${not empty proj.projectLink}">
                                    <a href="${proj.projectLink}" target="_blank" style="color:#4a90e2;">
                                        <i class="bi bi-box-arrow-up-right"></i> Live Demo
                                    </a>
                                </c:if>
                            </div>
                        </div>
                    </c:forEach>
                    <hr>
                </c:if>

                <!-- Add New Project(s) -->
                <h3 style="font-size:16px; color:#555; margin-bottom:15px; font-weight:600;">
                    <i class="bi bi-plus-circle"></i> Add New Project(s)
                </h3>

                <div id="projectsContainer">
                    <!-- New project blocks injected here by JS -->
                    <div class="empty-state" id="projectEmptyMsg">
                        <i class="bi bi-folder-plus"></i>
                        <p>Click "Add Project" to add a new project.</p>
                    </div>
                </div>

                <button type="button" class="add-more-btn" onclick="addProject()">
                    <i class="bi bi-plus-circle"></i> Add Project
                </button>
                <br><br>
                <button type="submit" class="submit-btn" id="saveProjectsBtn" style="display:none;">
                    <i class="bi bi-save"></i> Save Projects
                </button>
            </form>

        </div><!-- /tab-content -->
    </div><!-- /tabbed-content -->

</div><!-- /main-wrapper -->

<script>
    // ─── TAB NAVIGATION ───────────────────────────────────────────
    function showForm(formId, clickedTab) {
        document.querySelectorAll('.tab-item').forEach(t => t.classList.remove('active'));
        clickedTab.classList.add('active');
        document.querySelectorAll('.tab-content .form').forEach(f => f.classList.remove('active'));
        document.getElementById(formId).classList.add('active');
    }

    // ─── TOAST ───────────────────────────────────────────────────
    function showToast(message, type = 'success') {
        const container = document.getElementById('toastContainer');
        const toast = document.createElement('div');
        toast.className = 'toast ' + type;
        toast.innerHTML = '<i class="bi bi-' + (type === 'success' ? 'check-circle-fill' : 'exclamation-circle-fill') + '"></i> ' + message;
        container.appendChild(toast);
        setTimeout(() => toast.remove(), 3500);
    }

    // ─── DELETE FROM DB ──────────────────────────────────────────
    function deleteRecord(type, id, blockId, btn) {
        if (!confirm('Are you sure you want to delete this ' + type + '? This cannot be undone.')) return;

        btn.classList.add('loading');
        btn.innerHTML = '<i class="bi bi-hourglass-split"></i> Deleting...';

        const urlMap = {
            education:  '/deleteEducation/',
            experience: '/deleteExperience/',
            skill:      '/deleteSkill/',
            project:    '/deleteProject/'
        };

        fetch(urlMap[type] + id, {
            method: 'DELETE',
            headers: { 'Content-Type': 'application/json' }
        })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                const block = document.getElementById(blockId);
                block.style.transition = 'all 0.3s ease';
                block.style.opacity = '0';
                block.style.transform = 'translateX(-20px)';
                setTimeout(() => block.remove(), 300);
                showToast(type.charAt(0).toUpperCase() + type.slice(1) + ' deleted successfully!', 'success');
            } else {
                btn.classList.remove('loading');
                btn.innerHTML = '<i class="bi bi-trash"></i> Remove';
                showToast(data.message || 'Failed to delete.', 'error');
            }
        })
        .catch(err => {
            btn.classList.remove('loading');
            btn.innerHTML = '<i class="bi bi-trash"></i> Remove';
            showToast('Network error. Please try again.', 'error');
        });
    }

    // ─── ADD EDUCATION ───────────────────────────────────────────
    function addEducation() {
        const container = document.getElementById("educationContainer");
        const emptyState = container.querySelector('.empty-state');
        if (emptyState) emptyState.remove();

        const div = document.createElement("div");
        div.className = "education-block";
        div.innerHTML = `
            <input type="text" name="degree[]" placeholder="Degree (e.g., B.Tech, MBA)" required>
            <input type="text" name="specialization[]" placeholder="Specialization / Stream" required>
            <input type="text" name="college[]" placeholder="College / University Name" required>
            <input type="text" name="year[]" placeholder="Year of Passing" required>
            <input type="text" name="percentage[]" placeholder="Percentage / CGPA" required>
            <div class="btn-row">
                <span></span>
                <button type="button" class="remove-btn" onclick="this.closest('.education-block').remove()">
                    <i class="bi bi-trash"></i> Remove
                </button>
            </div>`;
        container.appendChild(div);
    }

    // ─── ADD EXPERIENCE ──────────────────────────────────────────
    function addExperience() {
        const container = document.getElementById("experienceContainer");
        const emptyState = container.querySelector('.empty-state');
        if (emptyState) emptyState.remove();

        const div = document.createElement("div");
        div.className = "experience-block";
        div.innerHTML = `
            <input type="text" name="companyName[]" placeholder="Company Name" required>
            <input type="text" name="role[]" placeholder="Job Title / Designation" required>
            <div class="form-grid-2">
                <input type="date" name="startDate[]" required>
                <input type="date" name="endDate[]">
            </div>
            <textarea name="description[]" placeholder="Brief description of your role and responsibilities"></textarea>
            <div class="btn-row">
                <span></span>
                <button type="button" class="remove-btn" onclick="this.closest('.experience-block').remove()">
                    <i class="bi bi-trash"></i> Remove
                </button>
            </div>`;
        container.appendChild(div);
    }

    // ─── ADD SKILL ───────────────────────────────────────────────
    function addSkill() {
        const container = document.getElementById("skillsContainer");
        const emptyState = container.querySelector('.empty-state');
        if (emptyState) emptyState.remove();

        const div = document.createElement("div");
        div.className = "skill-block";
        div.innerHTML = `
            <div class="form-grid-2">
                <input type="text" name="skillName[]" placeholder="Skill Name (e.g., Java, Python)" required>
                <input type="number" name="skillExp[]" placeholder="Years of Experience" min="0" step="0.5" required>
            </div>
            <div class="btn-row">
                <span></span>
                <button type="button" class="remove-btn" onclick="this.closest('.skill-block').remove()">
                    <i class="bi bi-trash"></i> Remove
                </button>
            </div>`;
        container.appendChild(div);
    }

    // ─── ADD PROJECT ─────────────────────────────────────────────
    function addProject() {
        const container = document.getElementById("projectsContainer");
        const emptyMsg = document.getElementById('projectEmptyMsg');
        if (emptyMsg) emptyMsg.remove();

        document.getElementById('saveProjectsBtn').style.display = 'inline-block';

        const div = document.createElement("div");
        div.className = "project-block";
        div.innerHTML = `
            <div class="form-grid-2">
                <input type="text" name="projectTitle[]" placeholder="Project Title *" required>
                <select name="projectStatus[]" required>
                    <option value="">-- Project Status --</option>
                    <option value="Completed">✅ Completed</option>
                    <option value="In Progress">🔄 In Progress</option>
                    <option value="Ongoing">⏳ Ongoing</option>
                </select>
            </div>

            <textarea name="projectDescription[]" placeholder="Project Description - What does this project do? *" required style="min-height:80px;"></textarea>

            <div style="margin-bottom:5px; font-size:13px; font-weight:600; color:#555;">
                <i class="bi bi-code-slash"></i> Technologies Used
                <span style="font-weight:400; color:#999;">(comma-separated: Java, Spring Boot, MySQL)</span>
            </div>
            <!-- Hidden field that holds the FULL comma string sent to server -->
            <input type="hidden" name="techStack[]" class="techStackHidden">
            <!-- Visible typed input — NOT submitted, just for display -->
            <input type="text" class="techStackVisible"
                placeholder="e.g., Java, Spring Boot, MySQL, React, AWS"
                oninput="previewTechTags(this)" autocomplete="off">
            <div class="tech-tags-preview" style="margin-top:-10px; margin-bottom:15px;"></div>

            <div class="form-grid-2">
                <div>
                    <label style="font-size:13px; color:#555; font-weight:600; display:block; margin-bottom:5px;">
                        <i class="bi bi-calendar-event"></i> Start Date
                    </label>
                    <input type="date" name="startDate[]" required>
                </div>
                <div>
                    <label style="font-size:13px; color:#555; font-weight:600; display:block; margin-bottom:5px;">
                        <i class="bi bi-calendar-check"></i> End Date
                        <span style="font-weight:400; color:#999;">(leave blank if ongoing)</span>
                    </label>
                    <input type="date" name="endDate[]">
                </div>
            </div>

            <div class="form-grid-2">
                <div>
                    <label style="font-size:13px; color:#555; font-weight:600; display:block; margin-bottom:5px;">
                        <i class="bi bi-github"></i> GitHub Link
                    </label>
                    <input type="url" name="githubLink[]" placeholder="https://github.com/your-repo" style="margin-bottom:0;">
                </div>
                <div>
                    <label style="font-size:13px; color:#555; font-weight:600; display:block; margin-bottom:5px;">
                        <i class="bi bi-box-arrow-up-right"></i> Live Demo / Project Link
                    </label>
                    <input type="url" name="projectLink[]" placeholder="https://yourproject.com" style="margin-bottom:0;">
                </div>
            </div>

            <div class="btn-row" style="margin-top:15px;">
                <span></span>
                <button type="button" class="remove-btn" onclick="removeNewProject(this)">
                    <i class="bi bi-trash"></i> Remove
                </button>
            </div>`;
        container.appendChild(div);
    }

    function removeNewProject(btn) {
        btn.closest('.project-block').remove();
        if (document.getElementById('projectsContainer').children.length === 0) {
            document.getElementById('saveProjectsBtn').style.display = 'none';
        }
    }

    // ─── TECH TAGS LIVE PREVIEW ──────────────────────────────────
    // Called on every keystroke in the VISIBLE input
    function previewTechTags(visibleInput) {
        const preview = visibleInput.nextElementSibling;
        const techs = visibleInput.value.split(',').map(t => t.trim()).filter(t => t !== '');
        preview.innerHTML = techs
            .map(t => '<span class="tech-tag"><i class="bi bi-code-slash"></i> ' + t + '</span>')
            .join('');

        // Sync value into the HIDDEN field so it is sent correctly to Spring
        const hiddenInput = visibleInput.previousElementSibling; // .techStackHidden
        hiddenInput.value = visibleInput.value;
    }

    // ─── SYNC HIDDEN FIELDS BEFORE FORM SUBMIT ───────────────────
    // Belt-and-suspenders: copy every visible input → its hidden pair
    document.getElementById('projectsForm').addEventListener('submit', function () {
        const blocks = document.querySelectorAll('#projectsContainer .project-block');
        blocks.forEach(function (block) {
            const visible = block.querySelector('.techStackVisible');
            const hidden  = block.querySelector('.techStackHidden');
            if (visible && hidden) {
                hidden.value = visible.value;  // full string e.g. "Java, Spring Boot, MySQL"
            }
        });
    });
</script>

</body>
</html>
