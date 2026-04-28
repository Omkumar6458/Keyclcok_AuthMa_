<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- ==================== VERIFICATION TAB ==================== -->
<div class="tab-pane" id="tab-verification">
  <div class="ref-section">
    <div class="input-group">
      <label class="input-label">Group</label>
      <div class="input-wrapper">
        <input type="text" class="input-field disabled" value="${sessionScope.group}" readonly tabindex="-1">
        <button class="input-icon-btn tooltip-trigger" aria-label="Group is locked">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
          <span class="tooltip-text">Fixed to default group</span>
        </button>
      </div>
    </div>
    <div class="input-group">
      <label class="input-label">Reference ID <span style="color:var(--danger)">*</span></label>
      <div class="input-wrapper">
        <input type="text" class="input-field" id="refId-verification" placeholder="Enter Reference ID" oninput="state.referenceId=this.value" onkeydown="if(event.key==='Enter'){document.querySelector('.browse-btn')?.focus()}">
        <button class="input-icon-btn tooltip-trigger" onclick="copyRefId('verification')" aria-label="Copy Reference ID">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="9" width="13" height="13" rx="2"/><path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"/></svg>
          <span class="tooltip-text">Copy Reference ID</span>
        </button>
      </div>
      <div class="validation-msg" id="refId-verification-error">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="12" height="12"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
        Reference ID is required
      </div>
    </div>
  </div>
  <div id="biometrics-verification">
    <!-- Injected by JS -->
  </div>
</div>
