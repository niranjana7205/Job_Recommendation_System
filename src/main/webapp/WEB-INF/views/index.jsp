<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>JobMatch - AI-Powered Job Recommendation System</title>
  <link rel="icon" href="favicon.ico">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link href="assets/css/nav.css" rel="stylesheet">
  <style>
    :root {
      --blue:      #0066FF;
      --blue-dark: #0047CC;
      --blue-soft: #EBF2FF;
      --blue-mid:  #4D94FF;
      --sky:       #00B4D8;
      --white:     #FFFFFF;
      --bg:        #F7F9FF;
      --dark:      #0D1B3E;
      --dark2:     #1E2D5A;
      --muted:     #5A6A8A;
      --border:    #DDE5F0;
    }

    *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
    html { scroll-behavior: smooth; }

    body {
      font-family: 'Inter', Arial, sans-serif;
      background: var(--white);
      color: var(--dark);
      overflow-x: hidden;
    }

    ::-webkit-scrollbar { width: 5px; }
    ::-webkit-scrollbar-thumb { background: var(--blue); border-radius: 3px; }


    /* ══════════════════════════════════════
       HERO — white bg, image on right
    ══════════════════════════════════════ */
    .hero {
      min-height: 100vh;
      padding-top: 72px;
      background: var(--white);
      display: flex;
      align-items: center;
      position: relative;
      overflow: hidden;
    }

    /* Subtle dot pattern */
    .hero::before {
      content: '';
      position: absolute; inset: 0;
      background-image: radial-gradient(circle, rgba(0,102,255,.1) 1px, transparent 1px);
      background-size: 30px 30px;
      pointer-events: none;
      opacity: .5;
    }

    /* Blue shape behind image */
    .hero::after {
      content: '';
      position: absolute;
      top: 0; right: 0;
      width: 48%;
      height: 100%;
      background:#fff;
      pointer-events: none;
    }

    .hero-inner {
      max-width: 1300px;
      margin: 0 auto;
      padding: 80px 48px;
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 60px;
      align-items: center;
      position: relative;
      z-index: 1;
      width: 100%;
    }

    @keyframes fadeUp {
      from { opacity: 0; transform: translateY(28px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    .hero-content { animation: fadeUp .8s ease both; }

    .hero-eyebrow {
      display: inline-flex; align-items: center; gap: 8px;
      background: var(--blue-soft);
      border: 1px solid rgba(0,102,255,.2);
      padding: 6px 16px;
      border-radius: 100px;
      font-size: 12px; font-weight: 700;
      color: var(--blue);
      letter-spacing: .5px;
      text-transform: uppercase;
      margin-bottom: 24px;
    }

    .hero-eyebrow .dot {
      width: 6px; height: 6px;
      background: var(--blue);
      border-radius: 50%;
      animation: pulse 2s ease infinite;
    }

    @keyframes pulse {
      0%,100% { transform: scale(1); opacity: 1; }
      50%      { transform: scale(1.5); opacity: .5; }
    }

    .hero h1 {
      font-family: 'Syne', sans-serif;
      font-size: clamp(38px, 5vw, 62px);
      font-weight: 800;
      line-height: 1.1;
      letter-spacing: -1.5px;
      color: var(--dark);
      margin-bottom: 20px;
    }

    .hero h1 .blue-word { color: var(--blue); }

    .hero-desc {
      font-size: 16px;
      line-height: 1.8;
      color: var(--muted);
      max-width: 490px;
      margin-bottom: 36px;
    }

    .hero-btns {
      display: flex; gap: 14px; flex-wrap: wrap;
      margin-bottom: 52px;
    }

    .btn-hero-main {
      padding: 14px 30px;
      background: var(--blue);
      color: #fff;
      border-radius: 10px;
      text-decoration: none;
      font-weight: 700; font-size: 15px;
      display: flex; align-items: center; gap: 9px;
      transition: all .3s;
      box-shadow: 0 4px 20px rgba(0,102,255,.35);
    }

    .btn-hero-main:hover {
      background: var(--blue-dark);
      transform: translateY(-2px);
      box-shadow: 0 8px 28px rgba(0,102,255,.45);
    }

    .btn-hero-sec {
      padding: 14px 30px;
      background: var(--white);
      color: var(--dark);
      border-radius: 10px;
      text-decoration: none;
      font-weight: 600; font-size: 15px;
      display: flex; align-items: center; gap: 9px;
      border: 1.5px solid var(--border);
      transition: all .3s;
    }

    .btn-hero-sec:hover {
      border-color: var(--blue);
      color: var(--blue);
      background: var(--blue-soft);
    }

    .hero-stats {
      display: flex; gap: 36px;
      padding-top: 26px;
      border-top: 1px solid var(--border);
    }

    .stat-num {
      font-family: 'Syne', sans-serif;
      font-size: 28px; font-weight: 800;
      color: var(--dark); line-height: 1;
    }

    .stat-num span { color: var(--blue); }

    .stat-lbl {
      font-size: 12px; font-weight: 500;
      color: var(--muted); margin-top: 4px;
    }

    /* Right image column */
    .hero-image {
      position: relative;
      animation: fadeUp .8s .15s ease both;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .hero-img-main {
      width: 100%;
      max-width: 540px;
      border-radius: 20px;
      object-fit: cover;
      box-shadow: 0 24px 60px rgba(0,102,255,.15);
      position: relative;
      z-index: 2;
      height:500px;
    }

    /* Floating stat chips on image */
    .hero-chip {
      position: absolute;
      background: var(--white);
      border-radius: 14px;
      padding: 12px 18px;
      box-shadow: 0 8px 32px rgba(0,102,255,.15);
      border: 1px solid rgba(0,102,255,.1);
      display: flex; align-items: center; gap: 10px;
      z-index: 3;
      animation: floatY 4s ease-in-out infinite;
    }

    .hero-chip.chip-a {
      top: 32px; left: -24px;
      animation-delay: 0s;
    }

    .hero-chip.chip-b {
      bottom: 48px; right: -24px;
      animation-delay: 2s;
    }

    @keyframes floatY {
      0%, 100% { transform: translateY(0); }
      50%       { transform: translateY(-10px); }
    }

    .chip-icon {
      width: 36px; height: 36px;
      border-radius: 9px;
      display: flex; align-items: center; justify-content: center;
      font-size: 18px; flex-shrink: 0;
    }

    .chip-title { font-size: 13px; font-weight: 700; color: var(--dark); }
    .chip-sub   { font-size: 11px; color: var(--muted); }

    /* ══════════════════════════════════════
       ABOUT SECTION — #f7f9ff bg, straight dividers
    ══════════════════════════════════════ */
    .about-section {
      background: var(--bg);
      border-top: 1px solid var(--border);
      border-bottom: 1px solid var(--border);
      padding: 100px 0;
    }

    .about-inner {
      max-width: 1300px;
      margin: 0 auto;
      padding: 0 48px;
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 80px;
      align-items: center;
    }

    /* Image side */
    .about-imgs {
      position: relative;
      height: 460px;
    }

    .aimg-main {
      position: absolute;
      width: 68%; height: 320px;
      object-fit: cover;
      border-radius: 18px;
      top: 0; left: 0;
      box-shadow: 0 20px 50px rgba(0,102,255,.12);
    }

    .aimg-sec {
      position: absolute;
      width: 52%; height: 210px;
      object-fit: cover;
      border-radius: 18px;
      bottom: 0; right: 0;
      border: 5px solid var(--bg);
      box-shadow: 0 10px 30px rgba(0,0,0,.1);
    }

    .about-stat-chip {
      position: absolute;
      top: 44%; left: 50%;
      transform: translate(-50%, -50%);
      background: var(--white);
      border-radius: 14px;
      padding: 14px 20px;
      box-shadow: 0 10px 32px rgba(0,102,255,.15);
      text-align: center;
      min-width: 110px;
      border: 1px solid rgba(0,102,255,.1);
    }

    .asc-val {
      font-family: 'Syne', sans-serif;
      font-size: 28px; font-weight: 800;
      color: var(--blue); line-height: 1;
    }

    .asc-lbl { font-size: 12px; color: var(--muted); margin-top: 3px; }

    /* Text side */
    .section-kicker {
      display: inline-flex; align-items: center; gap: 8px;
      font-size: 12px; font-weight: 700;
      color: var(--blue);
      text-transform: uppercase; letter-spacing: 1px;
      margin-bottom: 14px;
    }

    .section-kicker::before {
      content: '';
      width: 20px; height: 2px;
      background: var(--blue);
      border-radius: 2px;
    }

    .section-h {
      font-family: 'Syne', sans-serif;
      font-size: clamp(26px, 3vw, 40px);
      font-weight: 800;
      letter-spacing: -1px;
      line-height: 1.15;
      color: var(--dark);
      margin-bottom: 16px;
    }

    .section-h .blue-word { color: var(--blue); }

    .section-p {
      font-size: 15px;
      line-height: 1.8;
      color: var(--muted);
      margin-bottom: 30px;
    }

    .feat-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 14px;
    }

    .feat {
      background: var(--white);
      border-radius: 14px;
      padding: 18px;
      border: 1px solid var(--border);
      transition: all .3s;
    }

    .feat:hover {
      border-color: var(--blue);
      box-shadow: 0 4px 18px rgba(0,102,255,.1);
      transform: translateY(-2px);
    }

    .feat-ico {
      width: 38px; height: 38px;
      background: var(--blue-soft);
      border-radius: 9px;
      display: flex; align-items: center; justify-content: center;
      font-size: 17px; color: var(--blue);
      margin-bottom: 11px;
    }

    .feat-t { font-weight: 700; font-size: 13px; color: var(--dark); margin-bottom: 4px; }
    .feat-d { font-size: 12px; color: var(--muted); line-height: 1.6; }

    /* ══════════════════════════════════════
       PORTALS — white bg, straight dividers
    ══════════════════════════════════════ */
    .portals-section {
      background: var(--white);
      border-bottom: 1px solid var(--border);
      padding: 100px 48px;
    }

    .portals-head {
      max-width: 1300px;
      margin: 0 auto 52px;
      text-align: center;
    }

    .portals-head .section-kicker { justify-content: center; }

    .portals-grid {
      max-width: 1300px;
      margin: 0 auto;
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 22px;
    }

    .pcard {
      border-radius: 18px;
      padding: 34px 28px;
      position: relative;
      border: 1.5px solid var(--border);
      background: var(--white);
      transition: all .3s;
      overflow: hidden;
    }

    /* Top color bar */
    .pcard::before {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 4px;
    }

    .pcard.sk::before   { background: var(--blue); }
    .pcard.em::before   { background: #22c55e; }
    .pcard.ad::before   { background: #a855f7; }

    .pcard:hover {
      transform: translateY(-6px);
      box-shadow: 0 18px 48px rgba(0,102,255,.12);
      border-color: transparent;
    }

    .p-ic {
      width: 52px; height: 52px;
      border-radius: 13px;
      display: flex; align-items: center; justify-content: center;
      font-size: 24px; margin-bottom: 18px;
    }

    .sk .p-ic { background: var(--blue-soft);          color: var(--blue); }
    .em .p-ic { background: rgba(34,197,94,.1);        color: #16a34a; }
    .ad .p-ic { background: rgba(168,85,247,.1);       color: #9333ea; }

    .p-t {
      font-family: 'Syne', sans-serif;
      font-size: 20px; font-weight: 800;
      color: var(--dark); margin-bottom: 10px;
    }

    .p-d {
      font-size: 14px; line-height: 1.75;
      color: var(--muted); margin-bottom: 20px;
    }

    .p-list {
      list-style: none;
      display: flex; flex-direction: column; gap: 8px;
      margin-bottom: 24px;
    }

    .p-list li {
      font-size: 13px;
      display: flex; align-items: center; gap: 9px;
      color: var(--dark2);
    }

    .chk {
      width: 18px; height: 18px; border-radius: 50%;
      display: flex; align-items: center; justify-content: center;
      font-size: 9px; font-weight: 800; flex-shrink: 0;
    }

    .sk .chk { background: var(--blue-soft);        color: var(--blue); }
    .em .chk { background: rgba(34,197,94,.12);    color: #16a34a; }
    .ad .chk { background: rgba(168,85,247,.12);   color: #9333ea; }

    .p-btn {
      display: inline-flex; align-items: center; gap: 8px;
      padding: 11px 22px; border-radius: 9px;
      text-decoration: none; font-weight: 700; font-size: 13px;
      transition: all .3s;
    }

    .sk .p-btn { background: var(--blue);  color: #fff; box-shadow: 0 3px 14px rgba(0,102,255,.35); }
    .em .p-btn { background: #22c55e;      color: #fff; box-shadow: 0 3px 14px rgba(34,197,94,.3); }
    .ad .p-btn { background: #a855f7;      color: #fff; box-shadow: 0 3px 14px rgba(168,85,247,.3); }

    .p-btn:hover { transform: translateY(-2px); filter: brightness(1.08); }

    /* ══════════════════════════════════════
       FOOTER — dark navy bg, straight top
    ══════════════════════════════════════ */
    footer {
      background: var(--dark);
      border-top: 1px solid rgba(255,255,255,.08);
    }

    .f-top {
      max-width: 1300px;
      margin: 0 auto;
      padding: 70px 48px 48px;
      display: grid;
      grid-template-columns: 1.6fr 1fr 1fr 1fr;
      gap: 48px;
    }

    .f-brand-row {
      display: flex; align-items: center; gap: 10px;
      margin-bottom: 14px;
    }

    .f-logo-ic {
      width: 36px; height: 36px;
      background: var(--blue);
      border-radius: 8px;
      display: flex; align-items: center; justify-content: center;
      color: #fff; font-size: 16px;
    }

    .f-logo-txt {
      font-family: 'Syne', sans-serif;
      font-size: 20px; font-weight: 800;
      color: #fff;
    }

    .f-tagline {
      font-size: 14px; line-height: 1.8;
      color: rgba(255,255,255,.5);
      margin-bottom: 22px;
    }

    .f-socials {
      display: flex; gap: 9px; list-style: none;
    }

    .f-socials a {
      width: 36px; height: 36px;
      border-radius: 9px;
      background: rgba(255,255,255,.06);
      display: flex; align-items: center; justify-content: center;
      color: rgba(255,255,255,.5); font-size: 16px;
      text-decoration: none;
      border: 1px solid rgba(255,255,255,.08);
      transition: all .2s;
    }

    .f-socials a:hover {
      background: var(--blue);
      color: #fff;
      border-color: var(--blue);
    }

    .f-col-title {
      font-family: 'Syne', sans-serif;
      font-size: 13px; font-weight: 700;
      color: #fff;
      text-transform: uppercase; letter-spacing: .8px;
      margin-bottom: 18px;
    }

    .f-links {
      list-style: none;
      display: flex; flex-direction: column; gap: 10px;
    }

    .f-links a {
      font-size: 14px; color: rgba(255,255,255,.45);
      text-decoration: none; transition: color .2s;
    }

    .f-links a:hover { color: #fff; }

    .f-contact {
      font-size: 14px; line-height: 1.9;
      color: rgba(255,255,255,.45);
      margin-bottom: 18px;
    }

    .f-newsletter {
      display: flex; gap: 8px;
    }

    .f-newsletter input {
      flex: 1;
      padding: 10px 13px;
      background: rgba(255,255,255,.07);
      border: 1px solid rgba(255,255,255,.1);
      border-radius: 8px;
      color: #fff; font-size: 13px;
      outline: none; font-family: 'Plus Jakarta Sans', sans-serif;
      transition: border-color .2s;
    }

    .f-newsletter input::placeholder { color: rgba(255,255,255,.25); }
    .f-newsletter input:focus { border-color: var(--blue); }

    .f-newsletter button {
      width: 40px; height: 40px;
      background: var(--blue);
      border: none; border-radius: 8px;
      color: #fff; font-size: 15px; cursor: pointer;
      display: flex; align-items: center; justify-content: center;
      flex-shrink: 0;
      transition: background .2s;
    }

    .f-newsletter button:hover { background: var(--blue-dark); }

    .f-bottom {
      max-width: 1300px;
      margin: 0 auto;
      padding: 22px 48px;
      border-top: 1px solid rgba(255,255,255,.08);
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 10px;
    }

    .f-bottom-links {
      display: flex; gap: 20px; list-style: none;
    }

    .f-bottom-links a {
      font-size: 13px; color: rgba(255,255,255,.35);
      text-decoration: none; transition: color .2s;
    }

    .f-bottom-links a:hover { color: #fff; }

    .f-copy { font-size: 13px; color: rgba(255,255,255,.3); }

    /* Back to top */
    .btop {
      position: fixed;
      bottom: 28px; right: 28px;
      width: 46px; height: 46px;
      background: var(--blue);
      border-radius: 12px;
      display: flex; align-items: center; justify-content: center;
      color: #fff; font-size: 20px;
      text-decoration: none;
      box-shadow: 0 4px 18px rgba(0,102,255,.4);
      opacity: 0; transform: translateY(20px);
      transition: all .3s; z-index: 998;
    }

    .btop.show { opacity: 1; transform: translateY(0); }
    .btop:hover { transform: translateY(-3px); }

    /* ══════════════ RESPONSIVE ══════════════ */
    @media (max-width: 1100px) {
      .hero-inner    { grid-template-columns: 1fr; }
      .hero::after   { display: none; }
      .hero-image    { display: none; }
      .about-inner   { grid-template-columns: 1fr; }
      .about-imgs    { display: none; }
      .portals-grid  { grid-template-columns: 1fr 1fr; }
      .f-top         { grid-template-columns: 1fr 1fr; gap: 34px; }
    }

    @media (max-width: 768px) {
      header         { padding: 0 20px; }
      nav, .nav-acts { display: none; }
      .ham           { display: flex; }
      .hero-inner    { padding: 70px 20px; }
      .hero-stats    { flex-wrap: wrap; gap: 18px; }
      .about-section { padding: 70px 0; }
      .about-inner   { padding: 0 20px; }
      .portals-section { padding: 70px 20px; }
      .portals-grid  { grid-template-columns: 1fr; }
      .feat-grid     { grid-template-columns: 1fr; }
      .f-top         { grid-template-columns: 1fr; padding: 48px 20px 28px; }
      .f-bottom      { padding: 18px 20px; flex-direction: column; align-items: flex-start; }
    }
  </style>
</head>
<body>

<!-- ══════════════════════ HEADER ══════════════════════ -->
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
           <li><a href="${pageContext.request.contextPath}/" class="xl mk ${currentPage eq 'home' ? 'active' : ''}">Home</a></li>
           <li><a href="${pageContext.request.contextPath}/User_Register" class="xl  ${currentPage eq 'User_Register' ? 'active' : ''}">User Register</a></li>
           <li><a href="${pageContext.request.contextPath}/User_Login" class="xl ${currentPage eq 'User_Login' ? 'active' : ''}">User Login</a></li>
           <li><a href="${pageContext.request.contextPath}/Company_Register" class="xl ${currentPage eq 'Company_Register' ? 'active' : ''}">Company Register</a></li>
           <li><a href="${pageContext.request.contextPath}/Company_Login" class="xl ${currentPage eq 'Company_Login' ? 'active' : ''}">Company Login</a></li>
           <li><a href="${pageContext.request.contextPath}/AdminLogin" class="xl ${currentPage eq 'Admin_Login' ? 'active' : ''}">Admin Login</a></li>
        </ul>
      </nav>
    </div>
  </div>
</header>

<!-- ══════════════════════ HERO ══════════════════════ -->
<section class="hero">
  <div class="hero-inner">

    <!-- Left: content -->
    <div class="hero-content">


      <h1>
        Find Your<br>
        <span class="blue-word">Dream Job</span><br>
        with AI Power
      </h1>

      <p class="hero-desc">
        JobMatch uses advanced artificial intelligence to connect talented professionals
        with their perfect career opportunities. Our smart algorithm analyzes your skills,
        experience, and preferences to recommend jobs that truly match your profile and
        career aspirations.
      </p>

      <div class="hero-btns">
        <a href="${pageContext.request.contextPath}/User_Register" class="btn-hero-main">
          <i class="bi bi-rocket-takeoff-fill"></i> Get Started Now
        </a>
        <a href="${pageContext.request.contextPath}/Company_Register" class="btn-hero-sec">
          <i class="bi bi-building"></i> Post a Job Today
        </a>
      </div>


    </div>

    <!-- Right: hero image with floating chips -->
    <div class="hero-image">
      <!-- Floating chips -->


      <!-- Hero image — using existing project image -->
      <img src="images/header.jpg" alt="JobMatch - AI Job Recommendations" class="hero-img-main">
    </div>

  </div>
</section>

<!-- ══════════════════════ ABOUT ══════════════════════ -->
<section class="about-section">
  <div class="about-inner">

    <!-- Image collage -->
    <div class="about-imgs">
      <img src="images/about-01.png" alt="Job Matching"    class="aimg-main">
      <img src="images/about-03.png" alt="Success Stories" class="aimg-sec">

    </div>

    <!-- Text -->
    <div>
      <div class="section-kicker">Why Choose JobMatch</div>
      <h2 class="section-h">
        We Connect <span class="blue-word">Talent</span><br>
        with Opportunity Using<br>Smart Technology
      </h2>
      <p class="section-p">
        JobMatch leverages cutting-edge AI algorithms to understand your unique skills,
        experience, and career goals. We don't just match keywords – we analyze
        compatibility between candidates and companies to ensure the perfect fit
        for both parties.
      </p>

      <div class="feat-grid">
        <div class="feat">
          <div class="feat-ico"><i class="bi bi-robot"></i></div>
          <div class="feat-t">✓ AI-Powered Matching</div>
          <div class="feat-d">Smart algorithms that learn from your preferences</div>
        </div>
        <div class="feat">
          <div class="feat-ico"><i class="bi bi-bell-fill"></i></div>
          <div class="feat-t">✓ Real-Time Job Alerts</div>
          <div class="feat-d">Get notified instantly when new opportunities arise</div>
        </div>
        <div class="feat">
          <div class="feat-ico"><i class="bi bi-graph-up-arrow"></i></div>
          <div class="feat-t">✓ Career Growth Tracking</div>
          <div class="feat-d">Monitor your progress and skill development</div>
        </div>
        <div class="feat">
          <div class="feat-ico"><i class="bi bi-chat-dots-fill"></i></div>
          <div class="feat-t">✓ Direct Employer Connect</div>
          <div class="feat-d">Connect directly with hiring managers</div>
        </div>
      </div>
    </div>

  </div>
</section>

<!-- ══════════════════════ PORTALS ══════════════════════ -->
<section class="portals-section">
  <div class="portals-head">
    <div class="section-kicker">Get Started Today</div>
    <h2 class="section-h">Choose Your Portal</h2>
    <p class="section-p" style="max-width:520px; margin:0 auto;">
      Whether you're looking for a job, hiring talent, or managing the platform —
      we have exactly the right tools for you.
    </p>
  </div>

  <div class="portals-grid">

    <!-- Job Seeker -->
    <div class="pcard sk">
      <div class="p-ic"><i class="bi bi-person-fill"></i></div>
      <div class="p-t">Job Seekers</div>
      <div class="p-d">Create your profile, upload your resume, and let AI find jobs that truly match your skills and career goals.</div>
      <ul class="p-list">
        <li><span class="chk">✓</span> Unlimited Job Applications</li>
        <li><span class="chk">✓</span> AI Job Recommendations</li>
        <li><span class="chk">✓</span> Resume Builder &amp; Upload</li>
        <li><span class="chk">✓</span> Real-Time Application Status</li>
        <li><span class="chk">✓</span> Chat with Employers</li>
      </ul>
      <a href="${pageContext.request.contextPath}/User_Register" class="p-btn">
        <i class="bi bi-arrow-right-circle-fill"></i> Register as Job Seeker
      </a>
    </div>

    <!-- Employer -->
    <div class="pcard em">
      <div class="p-ic"><i class="bi bi-building-fill"></i></div>
      <div class="p-t">Employers</div>
      <div class="p-d">Post jobs, review applications, shortlist candidates, and hire the best talent for your team — all in one place.</div>
      <ul class="p-list">
        <li><span class="chk">✓</span> Post Unlimited Jobs</li>
        <li><span class="chk">✓</span> Access Candidate Database</li>
        <li><span class="chk">✓</span> Shortlist &amp; Track Applicants</li>
        <li><span class="chk">✓</span> Analytics Dashboard</li>
        <li><span class="chk">✓</span> Direct Candidate Chat</li>
      </ul>
      <a href="${pageContext.request.contextPath}/Company_Register" class="p-btn">
        <i class="bi bi-arrow-right-circle-fill"></i> Register as Employer
      </a>
    </div>

    <!-- Admin -->
    <div class="pcard ad">
      <div class="p-ic"><i class="bi bi-shield-fill-check"></i></div>
      <div class="p-t">Admin</div>
      <div class="p-d">Manage users, approve companies, oversee the platform, and access full analytics and system controls.</div>
      <ul class="p-list">
        <li><span class="chk">✓</span> User &amp; Company Approvals</li>
        <li><span class="chk">✓</span> Platform Analytics</li>
        <li><span class="chk">✓</span> Job Management</li>
        <li><span class="chk">✓</span> Full Access Reports</li>
        <li><span class="chk">✓</span> System Configuration</li>
      </ul>
      <a href="${pageContext.request.contextPath}/AdminLogin" class="p-btn">
        <i class="bi bi-arrow-right-circle-fill"></i> Admin Login
      </a>
    </div>

  </div>
</section>

<!-- ══════════════════════ FOOTER ══════════════════════ -->
<footer>
  <div class="f-top">

    <!-- Brand -->
    <div>
      <div class="f-brand-row">
        <div class="f-logo-ic"><i class="bi bi-stripe"></i></div>
        <span class="f-logo-txt">Skill Gap</span>
      </div>
      <p class="f-tagline">
        Your trusted partner in finding the perfect career opportunity.
        We're committed to connecting talent with opportunity.
      </p>
      <ul class="f-socials">
        <li><a href="#"><i class="bi bi-facebook"></i></a></li>
        <li><a href="#"><i class="bi bi-twitter"></i></a></li>
        <li><a href="#"><i class="bi bi-linkedin"></i></a></li>
        <li><a href="#"><i class="bi bi-instagram"></i></a></li>
      </ul>
    </div>

    <!-- Quick Links -->
    <div>
      <div class="f-col-title">Quick Links</div>
      <ul class="f-links">
        <li><a href="${pageContext.request.contextPath}/">Home</a></li>
        <li><a href="${pageContext.request.contextPath}/User_Register">Find Jobs</a></li>
        <li><a href="${pageContext.request.contextPath}/Company_Register">Post Jobs</a></li>
        <li><a href="#">About Us</a></li>
        <li><a href="#">Contact</a></li>
      </ul>
    </div>

    <!-- For Job Seekers -->
    <div>
      <div class="f-col-title">For Job Seekers</div>
      <ul class="f-links">
        <li><a href="${pageContext.request.contextPath}/User_Register">Create Account</a></li>
        <li><a href="${pageContext.request.contextPath}/User_Login">Login</a></li>
        <li><a href="#">Browse Jobs</a></li>
        <li><a href="#">Career Resources</a></li>
        <li><a href="#">Resume Tips</a></li>
      </ul>
    </div>

    <!-- For Employers + Contact -->
    <div>


      <div class="f-col-title">Contact Us</div>
      <div class="f-contact">
        📍 123 Tech Park, Innovation<br>
        Bangalore, Karnataka 560001, India<br>
        📧 info@jobmatch.com<br>
        📞 +91 80 1234 5678
      </div>
      <div class="f-newsletter">
        <input type="email" placeholder="Email address">
        <button type="button"><i class="bi bi-send-fill"></i></button>
      </div>
    </div>

  </div>


</footer>



<script>
  const hdr  = document.getElementById('hdr');
  const btop = document.getElementById('btop');

  window.addEventListener('scroll', () => {
    hdr.classList.toggle('stuck', scrollY > 30);
    btop.classList.toggle('show', scrollY > 300);
  });

  btop.addEventListener('click', e => {
    e.preventDefault();
    window.scrollTo({ top: 0, behavior: 'smooth' });
  });

  function toggleNav() {
    const nav = document.querySelector('nav');
    const act = document.querySelector('.nav-acts');
    const open = nav.style.display === 'flex';
    nav.style.cssText = open ? '' :
      'display:flex;flex-direction:column;position:fixed;top:72px;left:0;right:0;background:#fff;padding:16px 20px;border-bottom:1px solid #DDE5F0;z-index:999;box-shadow:0 10px 30px rgba(0,0,0,.08);';
    act.style.cssText = open ? '' :
      'display:flex;flex-direction:column;position:fixed;bottom:0;left:0;right:0;background:#fff;padding:14px 20px;border-top:1px solid #DDE5F0;z-index:999;gap:10px;';
  }
</script>
</body>
</html>
