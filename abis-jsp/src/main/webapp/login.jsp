<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<% long __assetV = System.currentTimeMillis() / 1000L; %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MagicalID-ABIS &bull; Authentication Terminal</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Exo+2:wght@300;400;500;600;700;800&family=JetBrains+Mono:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css?v=<%= __assetV %>">
</head>
<body>

<div id="page-content" style="opacity:0">
<!-- ===== HEX BACKGROUND ===== -->
<div class="bg-grid" aria-hidden="true">
  <svg width="100%" height="100%" xmlns="http://www.w3.org/2000/svg">
    <defs>
      <pattern id="hexGrid" width="56" height="100" patternUnits="userSpaceOnUse" patternTransform="scale(2)">
        <path d="M28 0 L56 16 L56 48 L28 64 L0 48 L0 16 Z" fill="none" stroke="rgba(240,165,0,0.04)" stroke-width="0.5"/>
        <path d="M28 36 L56 52 L56 84 L28 100 L0 84 L0 52 Z" fill="none" stroke="rgba(240,165,0,0.03)" stroke-width="0.5"/>
      </pattern>
      <radialGradient id="bgVignette" cx="50%" cy="50%" r="70%">
        <stop offset="0%" stop-color="rgba(240,165,0,0.02)"/>
        <stop offset="100%" stop-color="rgba(0,0,0,0)"/>
      </radialGradient>
    </defs>
    <rect width="200%" height="200%" x="-50%" y="-50%" fill="url(#hexGrid)" class="hex-pattern"/>
    <rect width="100%" height="100%" fill="url(#bgVignette)"/>
  </svg>
</div>

<!-- ===== BOKEH ORBS ===== -->
<div class="bokeh-container" aria-hidden="true">
  <div class="bokeh-orb"></div>
  <div class="bokeh-orb"></div>
  <div class="bokeh-orb"></div>
  <div class="bokeh-orb"></div>
  <div class="bokeh-orb"></div>
</div>

<!-- ===== LOGIN CARD ===== -->
<main class="login-card" role="main">

  <!-- CORNER ACCENTS -->
  <div class="corner-accent tl"></div>
  <div class="corner-accent tr"></div>
  <div class="corner-accent bl"></div>
  <div class="corner-accent br"></div>

  <!-- LEFT PANEL -->
  <div class="left-panel" aria-label="Biometric system branding">

    <!-- Circuit board pattern overlay -->
    <div class="circuit-pattern" aria-hidden="true"></div>

    <!-- BIOMETRIC HEXAGON TRIPTYCH — injected by JS -->
    <div class="cube-triptych" id="cubeTriptych" aria-hidden="true" style="visibility:hidden"></div>

    <div class="left-info">
      <div class="version-tag">ABIS v2.0</div>
      <div class="stats-text">
        15 Biometric Modalities<br>
        256-bit AES Encrypted<br>
        ISO/IEC 19795 Compliant
      </div>
    </div>

    <div class="modality-badges">
      <div class="badge">
        <svg viewBox="0 0 24 24"><path d="M12 2C9 2 6 4 6 8c0 2 0 4 1 6M18 8c0-2-1-4-3-5M9 22c0-4 0-8-1-11M12 19c0-3 0-6 .5-9M15 21c0-4 .5-7 .5-10M18 14c0-1 0-3-.5-4"/></svg>
        Fingerprint
      </div>
      <div class="badge">
        <svg viewBox="0 0 24 24"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
        Iris
      </div>
      <div class="badge">
        <svg viewBox="0 0 24 24"><circle cx="12" cy="8" r="5"/><path d="M3 21c0-4.4 4-8 9-8s9 3.6 9 8"/></svg>
        Face
      </div>
    </div>
  </div>

  <!-- RIGHT PANEL -->
  <div class="right-panel">
    <div class="logo">
      <span class="logo-text">
        <span class="logo-magical">MagicalID</span><span class="logo-abis">-ABIS</span>
      </span>
    </div>
    <div class="tagline">Biometric Identity Management System</div>

  <!---   <form class="login-form" id="loginForm" method="post" action="${pageContext.request.contextPath}/login" novalidate autocomplete="off"> -->
	<form class="login-form" id="loginForm" method="post"
	      action="${pageContext.request.contextPath}/login"
	      novalidate autocomplete="off">
		
		
      <div class="input-group" id="usernameGroup">
        <input type="text" id="username" name="username" placeholder="Username"
               autocomplete="username" required aria-label="Username"
               value="<c:out value='${username}'/>">
        <svg class="input-icon" viewBox="0 0 24 24" aria-hidden="true">
          <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2" stroke-linecap="round" stroke-linejoin="round"/>
          <circle cx="12" cy="7" r="4" stroke-linecap="round" stroke-linejoin="round"/>
        </svg>
        <label class="floating-label" for="username">Username</label>
        <div class="focus-line"></div>
        <div class="error-message" id="usernameError">Username is required</div>
      </div>

      <div class="input-group" id="passwordGroup">
        <input type="password" id="password" name="password" placeholder="Password"
               autocomplete="current-password" required aria-label="Password">
        <svg class="input-icon" viewBox="0 0 24 24" aria-hidden="true">
          <rect x="3" y="11" width="18" height="11" rx="2" ry="2" stroke-linecap="round" stroke-linejoin="round"/>
          <path d="M7 11V7a5 5 0 0 1 10 0v4" stroke-linecap="round" stroke-linejoin="round"/>
        </svg>
        <label class="floating-label" for="password">Password</label>
        <div class="focus-line"></div>
        <button type="button" class="password-toggle" id="togglePassword" aria-label="Toggle password visibility">
          <svg id="eyeIcon" viewBox="0 0 24 24">
            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" stroke-linecap="round" stroke-linejoin="round"/>
            <circle cx="12" cy="12" r="3" stroke-linecap="round" stroke-linejoin="round"/>
          </svg>
        </button>
        <div class="error-message" id="passwordError">Password is required</div>
      </div>

      <div class="remember-row">
        <div class="checkbox-custom">
          <input type="checkbox" id="remember" name="remember" aria-label="Remember this terminal">
          <span class="checkmark"></span>
        </div>
        <label class="remember-label" for="remember">Remember this terminal</label>
      </div>

      <div class="auth-btn-wrapper">
        <button type="submit" class="auth-btn" id="authBtn">
          <svg class="btn-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
            <path d="M7 11V7a5 5 0 0 1 9.9-1"/>
          </svg>
          <span class="btn-text">Authenticate</span>
          <span class="btn-loading">
            <svg class="fp-spinner" viewBox="0 0 24 24">
              <path d="M12 3c-3 0-6 2.5-6 6.5 0 2 .5 4 1.5 6"/>
            </svg>
            <span>Authenticating&hellip;</span>
          </span>
          <span class="btn-success">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                 stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
              <path d="M20 6L9 17l-5-5"/>
            </svg>
            <span>Access Granted</span>
          </span>
          <span class="btn-denied">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                 stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
              <circle cx="12" cy="12" r="10"/>
              <line x1="15" y1="9" x2="9" y2="15"/>
              <line x1="9" y1="9" x2="15" y2="15"/>
            </svg>
            <span>Access Denied</span>
          </span>
        </button>
      </div>

      <c:set var="defaultStatus" value="Access restricted to authorized personnel only"/>
      <div id="statusText"
           class="warning-text${empty error ? '' : ' is-error'}"
           data-default="${defaultStatus}"
           style="${empty error ? '' : 'opacity:1; animation:none;'}">
        <c:out value="${empty error ? defaultStatus : error}"/>
      </div>
    </form>
  </div>

</main>
</div><!-- /page-content -->

<script src="${pageContext.request.contextPath}/js/login.js?v=<%= __assetV %>"></script>
</body>
</html>