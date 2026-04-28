<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MagicalID-ABIS | Biometric Operations</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/main.css">
</head>
<body>

<%-- Pass server-side values to JS via data attributes --%>
<div id="serverData"
     data-context-path="${pageContext.request.contextPath}"
     data-operator="${sessionScope.operator}"
     data-group="${sessionScope.group}"
     data-applicant-id="${applicantId}"
     data-active-tab="${activeTab}"
     style="display:none;"></div>

<div class="app-container" id="appContainer">

  <%-- Flash messages --%>
  <jsp:include page="fragments/status-bar.jsp"/>

  <%-- Header with logo and progress bar --%>
  <jsp:include page="fragments/header.jsp"/>

  <!-- Main Panel -->
  <div class="main-panel" id="mainPanel">

    <%-- Tab navigation --%>
    <jsp:include page="fragments/tabs-nav.jsp"/>

    <!-- Tab Content -->
    <div class="tab-content">

      <%-- Dynamically include the active tab's content --%>
      <%-- All tabs are rendered but only the active one is visible (controlled by JS) --%>

      <%-- ENROLLMENT TAB --%>
      <jsp:include page="tabs/enrollment.jsp"/>

      <%-- IDENTIFICATION TAB --%>
      <jsp:include page="tabs/identification.jsp"/>

      <%-- VERIFICATION TAB --%>
      <jsp:include page="tabs/verification.jsp"/>

      <%-- DELETE TAB --%>
      <jsp:include page="tabs/delete.jsp"/>

      <%-- DASHBOARD TAB --%>
      <jsp:include page="tabs/dashboard.jsp"/>

    </div>
  </div>

  <!-- Reopen Button (when panel is closed) -->
  <button class="reopen-btn" onclick="reopenPanel()">
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="18" height="18"><polyline points="15 3 21 3 21 9"/><polyline points="9 21 3 21 3 15"/><line x1="21" y1="3" x2="14" y2="10"/><line x1="3" y1="21" x2="10" y2="14"/></svg>
    Open ABIS Panel
  </button>
</div>

<%-- Action Bar (Submit / Clear All / Close) --%>
<jsp:include page="fragments/bottom-actions.jsp"/>

<%-- Footer: Payload modal, Toast, Hidden inputs --%>
<jsp:include page="fragments/footer.jsp"/>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
<script>
// Set initial active tab from server-side attribute
(function() {
  var serverData = document.getElementById('serverData');
  if (serverData) {
    var activeTab = serverData.getAttribute('data-active-tab');
    var applicantId = serverData.getAttribute('data-applicant-id');

    // Set applicant ID from server if available
    if (applicantId && document.getElementById('applicantId')) {
      document.getElementById('applicantId').value = applicantId;
      if (typeof state !== 'undefined') {
        state.demographic.applicantId = applicantId;
      }
    }

    // Switch to server-determined active tab
    if (activeTab && typeof switchTab === 'function') {
      switchTab(activeTab);
    }
  }

  // Show flash messages as toasts
  var flashSuccess = document.getElementById('flashSuccess');
  var flashError = document.getElementById('flashError');
  if (flashSuccess && typeof showToast === 'function') {
    showToast(flashSuccess.getAttribute('data-message'), false);
  }
  if (flashError && typeof showToast === 'function') {
    showToast(flashError.getAttribute('data-message'), true);
  }
})();
</script>
</body>
</html>
