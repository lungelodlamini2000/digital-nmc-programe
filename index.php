<?php
require_once 'config.php';
?>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><?php echo SITE_NAME; ?></title>
  <meta name="description" content="NMC Input Subsidy Programme — Apply for subsidised agricultural inputs, track claims, verify payments, and manage operations in one secure platform.">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="assets/css/style.css">
  <link rel="stylesheet" href="assets/css/landing.css">
  <link rel="stylesheet" href="assets/css/mobile.css">
  <script src="assets/js/mobile-menu.js" defer></script>
</head>
<body class="landing-page">

  <!-- ═══════════════ TOP NAVIGATION BAR ═══════════════ -->
  <nav class="landing-nav" id="landing-nav">
    <div class="landing-nav-inner">
      <a href="index.php" class="landing-logo">
        <img src="assets/images/nmc-logo.jpg" alt="NMC Logo" class="landing-logo-img">
        <div class="landing-logo-text">
          <span class="landing-logo-title">NMC</span>
          <span class="landing-logo-sub">Input Subsidy Programme</span>
        </div>
      </a>
      <div class="landing-nav-links">
        <a href="#features" class="nav-link">Features</a>
        <a href="#how-it-works" class="nav-link">How It Works</a>
        <a href="manual/index.php" class="nav-link">Help</a>
        <a href="login.php" class="btn-nav btn-nav-outline">Login</a>
        <a href="register.php" class="btn-nav btn-nav-solid">Register</a>
        <button type="button" class="btn-theme-toggle" id="theme-toggle" title="Toggle dark mode" aria-label="Toggle dark mode">
          <span class="theme-icon-light">☀️</span>
          <span class="theme-icon-dark">🌙</span>
        </button>
      </div>
      <button class="mobile-menu-btn" id="mobile-menu-btn" aria-label="Open menu">
        <span></span><span></span><span></span>
      </button>
    </div>
  </nav>

  <!-- Mobile menu drawer -->
  <div class="mobile-drawer" id="mobile-drawer">
    <a href="#features" class="mobile-drawer-link">Features</a>
    <a href="#how-it-works" class="mobile-drawer-link">How It Works</a>
    <a href="manual/index.php" class="mobile-drawer-link">Help</a>
    <a href="login.php" class="mobile-drawer-link highlight">Login</a>
    <a href="register.php" class="mobile-drawer-link highlight">Register</a>
  </div>

  <!-- ═══════════════ HERO SECTION ═══════════════ -->
  <section class="landing-hero" id="hero">
    <!-- Animated background images -->
    <div class="hero-bg-slider">
      <div class="hero-bg-slide active" style="background-image: url('assets/images/maize_background.png')"></div>
      <div class="hero-bg-slide" style="background-image: url('assets/images/sorghum_background.png')"></div>
      <div class="hero-bg-slide" style="background-image: url('assets/images/beans_background.png')"></div>
    </div>
    <div class="hero-overlay"></div>

    <div class="hero-content">
      <div class="hero-badge-pill">
        <span class="badge-dot"></span>
        National Maize Corporation — Eswatini
      </div>
      <h1 class="hero-title">
        Empowering <span class="text-gradient">Eswatini's Farmers</span><br>
        Through Subsidised Inputs
      </h1>
      <p class="hero-subtitle">
        A professional subsidy management platform designed for farmers, dealers, and NMC administrators.
        Apply for inputs, track claims, verify payments, and manage operations with one secure system.
      </p>
      <div class="hero-cta-group">
        <a href="register.php" class="btn-hero btn-hero-primary">
          <span>Get Started</span>
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
        </a>
        <a href="login.php" class="btn-hero btn-hero-glass">
          <span>Login to Account</span>
        </a>
      </div>
      <p class="hero-footnote">
        New to the system? Register as a farmer to begin your subsidy journey.
      </p>
    </div>

    <!-- Scroll indicator -->
    <div class="scroll-indicator">
      <div class="scroll-mouse"><div class="scroll-dot"></div></div>
      <span>Scroll to explore</span>
    </div>
  </section>

  <!-- ═══════════════ STATISTICS BAR ═══════════════ -->
  <section class="stats-bar">
    <div class="stats-inner">
      <div class="stat-item">
        <span class="stat-number" data-target="3">3</span>
        <span class="stat-label">Crop Programmes</span>
      </div>
      <div class="stat-divider"></div>
      <div class="stat-item">
        <span class="stat-number">50%</span>
        <span class="stat-label">Subsidy Coverage</span>
      </div>
      <div class="stat-divider"></div>
      <div class="stat-item">
        <span class="stat-number">24/7</span>
        <span class="stat-label">Online Access</span>
      </div>
      <div class="stat-divider"></div>
      <div class="stat-item">
        <span class="stat-number">100%</span>
        <span class="stat-label">Transparent Process</span>
      </div>
    </div>
  </section>

  <!-- ═══════════════ FEATURES SECTION ═══════════════ -->
  <section class="landing-features" id="features">
    <div class="section-container">
      <div class="section-header">
        <span class="section-tag">Platform Features</span>
        <h2 class="section-title">Built for Every Stakeholder</h2>
        <p class="section-desc">Three powerful portals tailored for farmers, dealers, and administrators — each designed for clarity, speed, and transparency.</p>
      </div>

      <div class="features-grid">
        <!-- Farmer Card -->
        <div class="feature-card-new">
          <div class="feature-icon-wrap farmer-icon">
            <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2a5 5 0 0 1 5 5v1a5 5 0 0 1-10 0V7a5 5 0 0 1 5-5Z"/><path d="M20 21v-2a5 5 0 0 0-5-5H9a5 5 0 0 0-5 5v2"/></svg>
          </div>
          <h3>Farmer Portal</h3>
          <p>Submit applications, select input packages, monitor claim status, and upload payments from a streamlined dashboard built for clarity.</p>
          <ul class="feature-list">
            <li>Apply for subsidised inputs</li>
            <li>Select package & upload payment</li>
            <li>Choose dealer & claim inputs</li>
            <li>SMS verification notifications</li>
          </ul>
        </div>

        <!-- Dealer Card -->
        <div class="feature-card-new">
          <div class="feature-icon-wrap dealer-icon">
            <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M3 9h18v10a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V9Z"/><path d="m3 9 2.45-4.9A2 2 0 0 1 7.24 3h9.52a2 2 0 0 1 1.8 1.1L21 9"/><path d="M12 3v6"/></svg>
          </div>
          <h3>Dealer Portal</h3>
          <p>Manage stock, approve farmer claims, track distributions, and stay connected through an intuitive dealer management portal.</p>
          <ul class="feature-list">
            <li>Manage product inventory</li>
            <li>Verify farmer claim codes</li>
            <li>Track input distributions</li>
            <li>View allocated farmers</li>
          </ul>
        </div>

        <!-- Admin Card -->
        <div class="feature-card-new">
          <div class="feature-icon-wrap admin-icon">
            <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10Z"/><path d="m9 12 2 2 4-4"/></svg>
          </div>
          <h3>NMC Administration</h3>
          <p>Verify eligibility, approve applications, audit collections, and generate reports with a powerful console for full oversight.</p>
          <ul class="feature-list">
            <li>Approve farmer applications</li>
            <li>Manage dealer network</li>
            <li>Generate audit reports</li>
            <li>Monitor programme analytics</li>
          </ul>
        </div>
      </div>
    </div>
  </section>

  <!-- ═══════════════ HOW IT WORKS ═══════════════ -->
  <section class="landing-how" id="how-it-works">
    <div class="section-container">
      <div class="section-header">
        <span class="section-tag">Getting Started</span>
        <h2 class="section-title">How It Works</h2>
        <p class="section-desc">From registration to collecting your inputs — the process is simple and transparent.</p>
      </div>

      <div class="steps-grid">
        <div class="step-card">
          <div class="step-number">1</div>
          <h4>Register & Apply</h4>
          <p>Create an account, submit your details and application to NMC for approval.</p>
        </div>
        <div class="step-connector">
          <svg width="40" height="24" viewBox="0 0 40 24"><path d="M0 12h32m-8-8 8 8-8 8" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
        </div>
        <div class="step-card">
          <div class="step-number">2</div>
          <h4>Select Package & Pay</h4>
          <p>Choose your input package, commit your co-payment amount, and upload proof.</p>
        </div>
        <div class="step-connector">
          <svg width="40" height="24" viewBox="0 0 40 24"><path d="M0 12h32m-8-8 8 8-8 8" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
        </div>
        <div class="step-card">
          <div class="step-number">3</div>
          <h4>Choose Dealer</h4>
          <p>Select an agro-dealer near your location who has the stock available.</p>
        </div>
        <div class="step-connector">
          <svg width="40" height="24" viewBox="0 0 40 24"><path d="M0 12h32m-8-8 8 8-8 8" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
        </div>
        <div class="step-card">
          <div class="step-number">4</div>
          <h4>Claim Inputs</h4>
          <p>Present your verification code at the dealer to collect your subsidised inputs.</p>
        </div>
      </div>
    </div>
  </section>

  <!-- ═══════════════ CTA SECTION ═══════════════ -->
  <section class="landing-cta">
    <div class="cta-inner">
      <h2>Ready to Get Started?</h2>
      <p>Join the NMC Input Subsidy Programme today and access subsidised agricultural inputs for your farm.</p>
      <div class="cta-buttons">
        <a href="register.php" class="btn-hero btn-hero-primary">Register as a Farmer</a>
        <a href="manual/index.php" class="btn-hero btn-hero-glass">Read the Help</a>
      </div>
    </div>
  </section>

  <!-- ═══════════════ FOOTER ═══════════════ -->
  <footer class="landing-footer">
    <div class="footer-inner">
      <div class="footer-brand">
        <img src="assets/images/nmc-logo.jpg" alt="NMC Logo" class="footer-logo">
        <div>
          <strong>National Maize Corporation</strong>
          <span>Input Subsidy Programme — Eswatini</span>
        </div>
      </div>
      <div class="footer-links">
        <a href="login.php">Login</a>
        <a href="register.php">Register</a>
        <a href="manual/index.php">System Help</a>
      </div>
      <div class="footer-copy">
        &copy; <?php echo date('Y'); ?> National Maize Corporation. All rights reserved.
      </div>
    </div>
  </footer>

  <script>
    /* ── Background Slider ── */
    (function() {
      const slides = document.querySelectorAll('.hero-bg-slide');
      if (!slides.length) return;
      let current = 0;
      setInterval(() => {
        slides[current].classList.remove('active');
        current = (current + 1) % slides.length;
        slides[current].classList.add('active');
      }, 5000);
    })();

    /* ── Navbar scroll effect ── */
    (function() {
      const nav = document.getElementById('landing-nav');
      window.addEventListener('scroll', () => {
        nav.classList.toggle('scrolled', window.scrollY > 60);
      });
    })();

    /* ── Mobile menu ── */
    (function() {
      const btn = document.getElementById('mobile-menu-btn');
      const drawer = document.getElementById('mobile-drawer');
      btn.addEventListener('click', () => {
        btn.classList.toggle('open');
        drawer.classList.toggle('open');
      });
      // close on link click
      drawer.querySelectorAll('a').forEach(a => {
        a.addEventListener('click', () => {
          btn.classList.remove('open');
          drawer.classList.remove('open');
        });
      });
    })();

    /* ── Theme toggle ── */
    (function() {
      const toggle = document.getElementById('theme-toggle');
      if (localStorage.getItem('theme') === 'dark') {
        document.body.classList.add('dark-mode');
      }
      toggle.addEventListener('click', () => {
        document.body.classList.toggle('dark-mode');
        const mode = document.body.classList.contains('dark-mode') ? 'dark' : 'light';
        localStorage.setItem('theme', mode);
      });
    })();

    /* ── Smooth scroll for anchor links ── */
    document.querySelectorAll('a[href^="#"]').forEach(a => {
      a.addEventListener('click', e => {
        e.preventDefault();
        const target = document.querySelector(a.getAttribute('href'));
        if (target) target.scrollIntoView({ behavior: 'smooth', block: 'start' });
      });
    });

    /* ── Reveal on scroll (intersection observer) ── */
    (function() {
      const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            entry.target.classList.add('revealed');
          }
        });
      }, { threshold: 0.15 });

      document.querySelectorAll('.feature-card-new, .step-card, .stat-item').forEach(el => {
        el.classList.add('reveal-on-scroll');
        observer.observe(el);
      });
    })();
  </script>
</body>
</html>
