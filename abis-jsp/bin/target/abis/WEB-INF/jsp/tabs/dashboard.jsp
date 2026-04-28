<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- ==================== DASHBOARD TAB ==================== -->
<div class="tab-pane active" id="tab-dashboard">
  <div class="dashboard-grid">

    <!-- Server Health Card -->
    <div class="dashboard-card">
      <div class="dashboard-card-header">
        <div class="dashboard-card-title">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg>
          Server Health
        </div>
        <span class="dashboard-card-badge checking" id="dashServerBadge">Checking...</span>
      </div>

      <div class="server-status-display">
        <div class="server-status-indicator checking" id="dashServerIndicator">
          <svg id="dashServerIcon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12a9 9 0 1 1-6.219-8.56"/></svg>
        </div>
        <div class="server-status-info">
          <h3 id="dashServerTitle">Checking...</h3>
          <p id="dashServerSubtitle">Attempting to reach ABIS server</p>
        </div>
      </div>

      <div class="server-details-grid">
        <div class="server-detail-item">
          <div class="server-detail-label">Status Code</div>
          <div class="server-detail-value" id="dashStatusCode">---</div>
        </div>
        <div class="server-detail-item">
          <div class="server-detail-label">Response Time</div>
          <div class="server-detail-value" id="dashResponseTime">---</div>
        </div>
        <div class="server-detail-item">
          <div class="server-detail-label">Last Ping</div>
          <div class="server-detail-value" id="dashLastPing">---</div>
        </div>
      </div>

      <button class="dashboard-ping-btn" id="dashPingBtn" onclick="pingServer()">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg>
        Ping Server
      </button>
      <div class="dashboard-last-checked" id="dashPingTimestamp">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
        <span>Not checked yet</span>
      </div>
    </div>


  </div>
</div>
