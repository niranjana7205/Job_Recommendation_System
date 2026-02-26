<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Post Job / Internship</title>
  <meta name="viewport" content="width=device-width,initial-scale=1" />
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

    .container {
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
    input[type="url"],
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
    input[type="url"]:focus,
    input[type="date"]:focus,
    select:focus,
    textarea:focus {
      outline: none;
      border-color: #4a90e2;
      box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.1);
    }

    input[readonly] {
      background-color: #f9fafb;
      color: #666;
      cursor: not-allowed;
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

    .btn-preview {
      background: white;
      color: #4a90e2;
      border: 2px solid #4a90e2;
      padding: 14px 30px;
      border-radius: 6px;
      font-size: 16px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s ease;
    }

    .btn-preview:hover {
      background-color: #f0f7ff;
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

    .char-counter {
      text-align: right;
      font-size: 12px;
      color: #999;
      margin-top: 5px;
    }

    .char-counter.warning {
      color: #ff9800;
    }

    .char-counter.error {
      color: #dc3545;
    }

    /* Modal Overlay */
    .modal-overlay {
      display: none;
      position: fixed;
      inset: 0;
      background: rgba(0,0,0,0.45);
      z-index: 1000;
      justify-content: center;
      align-items: center;
    }

    .modal-overlay.show {
      display: flex;
    }

    .modal-box {
      background: white;
      border-radius: 10px;
      width: 90%;
      max-width: 560px;
      max-height: 80vh;
      overflow-y: auto;
      padding: 30px;
      box-shadow: 0 8px 30px rgba(0,0,0,0.2);
    }

    .modal-box h3 {
      font-size: 20px;
      margin-bottom: 20px;
      color: #1a1a1a;
      padding-bottom: 12px;
      border-bottom: 2px solid #f2f4f7;
    }

    .modal-row {
      display: flex;
      justify-content: space-between;
      padding: 10px 0;
      border-bottom: 1px solid #f2f4f7;
      font-size: 14px;
    }

    .modal-row span:first-child {
      font-weight: 600;
      color: #555;
      min-width: 140px;
    }

    .modal-row span:last-child {
      color: #333;
      text-align: right;
    }

    .modal-close-btn {
      margin-top: 20px;
      width: 100%;
      padding: 10px;
      background: #4a90e2;
      color: white;
      border: none;
      border-radius: 6px;
      font-size: 15px;
      cursor: pointer;
    }

    .modal-close-btn:hover {
      background: #357abd;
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

      .btn-submit,
      .btn-preview {
        width: 100%;
      }
    }
    .wo\/4 {
                    width: 50%;
                  }
  </style>
</head>
<body>

  <!-- JSP alert trigger (no template literals) -->
  <% if (request.getAttribute("msg") != null) { %>
  <script>
    window.onload = function() {
      showAlert("<%= request.getAttribute("msg") %>", "success");
    };
  </script>
  <% } %>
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
                    <li><a href="${pageContext.request.contextPath}/UploadJob" class="xl mk">Upload Job</a></li>
                    <li><a href="${pageContext.request.contextPath}/companyApplicants" class="xl">User Details</a></li>
                    <li><a href="${pageContext.request.contextPath}/shortlistedApplicants" class="xl">Shortlist</a></li>
                    <li><a href="${pageContext.request.contextPath}/Company_Chat_Requests" class="xl">Chat</a></li>
                    <li><a href="${pageContext.request.contextPath}/" class="xl">Logout</a></li>

        </ul>
      </nav>
    </div>
  </div>
</header>
  <!-- Header -->
  <div class="header">
    <div class="header-content">
      <h1><i class="bi bi-briefcase-fill"></i> Post a Job or Internship</h1>
      <p>Connect with talented candidates and grow your team</p>
    </div>
  </div>

  <!-- Main Container -->
  <div class="container" id="mainContainer">
    <div class="form-wrapper">

      <form action="${pageContext.request.contextPath}/upload_job" method="post" enctype="multipart/form-data" id="jobForm">

        <input type="hidden" name="CompanyEmail" value="${company.companyEmail}" />

        <!-- Basic Information -->
        <div class="section-header">
          <i class="bi bi-info-circle-fill"></i>
          <h2>Basic Information</h2>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label>Posting Type <span class="required">*</span></label>
            <select name="type" id="type" required>
              <option value="">Select Type</option>
              <option value="Full Time">Full Time Job</option>
              <option value="Part Time">Part Time Job</option>
              <option value="Internship">Internship</option>
              <option value="Contract">Contract</option>
            </select>
            <div class="help-text"><i class="bi bi-info-circle"></i> Choose whether this is a job or internship</div>
          </div>

          <div class="form-group">
            <label>Company Name <span class="required">*</span></label>
            <input type="text" name="company" value="${company.companyName}" required readonly />
          </div>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label>Job Title / Role <span class="required">*</span></label>
            <input type="text" name="role" id="role" placeholder="e.g., Software Engineer, Marketing Intern" required />
            <div class="help-text"><i class="bi bi-info-circle"></i> Be specific and clear about the role</div>
          </div>

          <div class="form-group">
            <label>Location <span class="required">*</span></label>
            <input type="text" name="location" value="${company.address}" required readonly />
          </div>
        </div>

        <!-- Work Details -->
        <div class="section-header">
          <i class="bi bi-gear-fill"></i>
          <h2>Work Details</h2>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label>Work Mode <span class="required">*</span></label>
            <select name="workType" required>
              <option value="">Select Work Mode</option>
              <option value="On-site">On-site / Office</option>
              <option value="Remote">Remote / Work from Home</option>
              <option value="Hybrid">Hybrid</option>
            </select>
          </div>

          <div class="form-group">
            <label>Experience Required <span class="optional">(optional)</span></label>
            <input type="text" name="experience" placeholder="e.g., 0-1, 2-4, 5+, Fresher" />
            <div class="help-text"><i class="bi bi-info-circle"></i> Specify years of experience needed</div>
          </div>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label>Salary / Stipend <span class="optional">(optional)</span></label>
            <input type="text" name="salary" id="salary" placeholder="e.g., ₹15,000/month or 10-20 LPA" />
            <div class="help-text"><i class="bi bi-info-circle"></i> Be transparent to attract better candidates</div>
          </div>

          <div class="form-group" id="durationGroup" style="display:none;">
            <label>Duration <span class="optional">(for internships)</span></label>
            <input type="text" name="duration" id="duration" placeholder="e.g., 3 months, 6 months" />
          </div>
        </div>

        <div class="form-group">
          <label>Application Deadline <span class="optional">(optional)</span></label>
          <input type="date" name="lastDate" id="lastDate" />
          <div class="help-text"><i class="bi bi-info-circle"></i> Last date for candidates to apply</div>
        </div>

        <!-- Job Description -->
        <div class="section-header">
          <i class="bi bi-file-text-fill"></i>
          <h2>Job Description</h2>
        </div>

        <div class="form-group">
          <label>Brief Description <span class="required">*</span></label>
          <textarea name="description" id="description" placeholder="Brief summary of the role and what makes it exciting..." rows="4" required maxlength="500"></textarea>
          <div class="char-counter" id="descCounter">0 / 500 characters</div>
        </div>

        <div class="form-group">
          <label>Key Responsibilities <span class="optional">(optional)</span></label>
          <textarea name="responsibilities" id="responsibilities" placeholder="Develop and maintain APIs&#10;Collaborate with cross-functional teams&#10;Write clean, maintainable code" rows="4"></textarea>
          <div class="help-text"><i class="bi bi-info-circle"></i> List main duties and expectations</div>
        </div>

        <div class="form-group">
          <label>Required Skills / Qualifications <span class="required">*</span></label>
          <input type="text" name="skillsRequired" id="skillsRequired" placeholder="e.g., Java, Spring Boot, MySQL, React" required />
          <div class="help-text"><i class="bi bi-info-circle"></i> Separate multiple skills with commas</div>
        </div>

        <!-- Application Details -->
        <div class="section-header">
          <i class="bi bi-envelope-fill"></i>
          <h2>Application Details</h2>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label>Application Link <span class="optional">(optional)</span></label>
            <input type="url" name="applyLink" placeholder="https://company.com/careers/apply" />
            <div class="help-text"><i class="bi bi-info-circle"></i> External application portal link</div>
          </div>

          <div class="form-group">
            <label>Contact Email <span class="required">*</span></label>
            <input type="email" name="contactEmail" placeholder="hr@company.com" required />
          </div>
        </div>

        <div class="form-group">
          <label>Upload Job Description (PDF/DOC) <span class="optional">(optional)</span></label>
          <input type="file" name="attachment" id="attachment" accept=".pdf,.doc,.docx" />
          <div class="help-text"><i class="bi bi-info-circle"></i> Upload detailed JD (max 5 MB)</div>
        </div>

        <div class="form-group">
          <label>Additional Notes <span class="optional">(optional)</span></label>
          <textarea name="notes" placeholder="Any extra information about benefits, company culture, or hiring process..." rows="3"></textarea>
        </div>

        <!-- Submit -->
        <div class="submit-section">
          <button type="button" class="btn-preview" onclick="previewJob()">
            <i class="bi bi-eye"></i> Preview
          </button>
          <button type="submit" class="btn-submit" id="submitBtn">
            <i class="bi bi-check-circle"></i> Publish Job
          </button>
        </div>

      </form>
    </div>
  </div>

  <!-- Preview Modal (no JSP EL conflict) -->
  <div class="modal-overlay" id="previewModal">
    <div class="modal-box">
      <h3><i class="bi bi-eye"></i> Job Preview</h3>
      <div id="previewBody"></div>
      <button class="modal-close-btn" onclick="closePreview()">Close Preview</button>
    </div>
  </div>

  <script>
    // ------------------------------------------------
    // showAlert — zero template literals
    // ------------------------------------------------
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

    // ------------------------------------------------
    // Duration field toggle
    // ------------------------------------------------
    document.getElementById('type').addEventListener('change', function () {
      var durationGroup = document.getElementById('durationGroup');
      var durationInput = document.getElementById('duration');

      if (this.value === 'Internship') {
        durationGroup.style.display = 'block';
        durationInput.setAttribute('required', 'required');
      } else {
        durationGroup.style.display = 'none';
        durationInput.removeAttribute('required');
        durationInput.value = '';
      }
    });

    // ------------------------------------------------
    // Character counter — plain concatenation
    // ------------------------------------------------
    var descTextarea = document.getElementById('description');
    var descCounter  = document.getElementById('descCounter');

    descTextarea.addEventListener('input', function () {
      var len = this.value.length;
      var max = parseInt(this.getAttribute('maxlength'), 10);
      descCounter.textContent = len + ' / ' + max + ' characters';

      descCounter.classList.remove('warning', 'error');
      if (len >= max)            descCounter.classList.add('error');
      else if (len > max * 0.9)  descCounter.classList.add('warning');
    });

    // ------------------------------------------------
    // Min date = today
    // ------------------------------------------------
    var today = new Date().toISOString().split('T')[0];
    document.getElementById('lastDate').setAttribute('min', today);

    // ------------------------------------------------
    // File size guard
    // ------------------------------------------------
    document.getElementById('attachment').addEventListener('change', function () {
      var file = this.files[0];
      if (file && (file.size / 1024 / 1024) > 5) {
        alert('File size should not exceed 5 MB.');
        this.value = '';
      }
    });

    // ------------------------------------------------
    // Form submit — validation + loading state
    // ------------------------------------------------
    document.getElementById('jobForm').addEventListener('submit', function (e) {
      var contactEmail  = document.querySelector('input[name="contactEmail"]').value.trim();
      var role          = document.getElementById('role').value.trim();
      var description   = document.getElementById('description').value.trim();

      if (!role)         { alert('Please enter a Job Title / Role.');      e.preventDefault(); return false; }
      if (!description)  { alert('Please provide a Brief Description.');   e.preventDefault(); return false; }
      if (!contactEmail) { alert('Please enter a Contact Email.');         e.preventDefault(); return false; }

      var btn = document.getElementById('submitBtn');
      btn.innerHTML = '<i class="bi bi-hourglass-split"></i> Publishing...';
      btn.disabled  = true;
    });

    // ------------------------------------------------
    // Preview modal — plain concatenation only
    // ------------------------------------------------
    function previewJob() {
      var role        = document.getElementById('role').value            || '—';
      var type        = document.getElementById('type').value            || '—';
      var company     = document.querySelector('input[name="company"]').value || '—';
      var location    = document.querySelector('input[name="location"]').value|| '—';
      var workType    = document.querySelector('select[name="workType"]').value|| '—';
      var experience  = document.querySelector('input[name="experience"]').value|| '—';
      var salary      = document.getElementById('salary').value          || '—';
      var duration    = document.getElementById('duration').value        || '—';
      var lastDate    = document.getElementById('lastDate').value        || '—';
      var description = document.getElementById('description').value     || '—';
      var skills      = document.getElementById('skillsRequired').value  || '—';
      var contactEmail= document.querySelector('input[name="contactEmail"]').value|| '—';

      var html = '<div class="modal-row"><span>Role</span><span>' + role + '</span></div>' +
                 '<div class="modal-row"><span>Type</span><span>' + type + '</span></div>' +
                 '<div class="modal-row"><span>Company</span><span>' + company + '</span></div>' +
                 '<div class="modal-row"><span>Location</span><span>' + location + '</span></div>' +
                 '<div class="modal-row"><span>Work Mode</span><span>' + workType + '</span></div>' +
                 '<div class="modal-row"><span>Experience</span><span>' + experience + '</span></div>' +
                 '<div class="modal-row"><span>Salary</span><span>' + salary + '</span></div>' +
                 '<div class="modal-row"><span>Duration</span><span>' + duration + '</span></div>' +
                 '<div class="modal-row"><span>Last Date</span><span>' + lastDate + '</span></div>' +
                 '<div class="modal-row"><span>Skills</span><span>' + skills + '</span></div>' +
                 '<div class="modal-row"><span>Contact</span><span>' + contactEmail + '</span></div>' +
                 '<div class="modal-row" style="flex-direction:column;align-items:flex-start;gap:8px;"><span>Description</span><span style="text-align:left;">' + description + '</span></div>';

      document.getElementById('previewBody').innerHTML = html;
      document.getElementById('previewModal').classList.add('show');
    }

    function closePreview() {
      document.getElementById('previewModal').classList.remove('show');
    }

    // Close modal when clicking outside
    document.getElementById('previewModal').addEventListener('click', function (e) {
      if (e.target === this) closePreview();
    });
  </script>

</body>
</html>
