<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!-- ==================== IDENTIFICATION TAB ==================== -->
<div class="tab-pane" id="tab-identification">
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
      <label class="input-label">Reference ID</label>
      <div class="input-wrapper">
        <input type="text" class="input-field" id="refId-identification" placeholder="Enter Reference ID" oninput="onIdentificationRefIdChange(this.value)">
        <button class="input-icon-btn tooltip-trigger" onclick="copyRefId('identification')" aria-label="Copy Reference ID">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="9" width="13" height="13" rx="2"/><path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"/></svg>
          <span class="tooltip-text">Copy Reference ID</span>
        </button>
      </div>
      <div class="ident-refid-hint" id="identRefIdHint" style="display:none;">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="14" height="14" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="12" y1="16" x2="12" y2="12"/><line x1="12" y1="8" x2="12.01" y2="8"/></svg>
        <span>Biometric capture is disabled when Reference ID is provided</span>
      </div>
    </div>
  </div>

  <!-- Search Mode Selector -->
  <div class="ident-mode-section">
    <div class="ident-mode-label">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
      Search Scope
    </div>
    <div class="ident-mode-toggle">
      <button class="ident-mode-btn active" id="identModeDbBtn" onclick="toggleIdentificationMode('database')">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><ellipse cx="12" cy="5" rx="9" ry="3"/><path d="M21 12c0 1.66-4 3-9 3s-9-1.34-9-3"/><path d="M3 5v14c0 1.66 4 3 9 3s9-1.34 9-3V5"/></svg>
        Entire Database
      </button>
      <button class="ident-mode-btn" id="identModeSuspectBtn" onclick="toggleIdentificationMode('suspects')">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
        Specific Suspects
      </button>
    </div>
    <div class="ident-mode-desc" id="identModeDesc">Compare captured biometrics against all records in the database.</div>

    <!-- Suspect Panel (slides open when "Specific Suspects" is selected) -->
    <div class="ident-suspect-panel" id="identSuspectPanel">
      <div class="ident-suspect-inner">
        <div class="ident-suspect-header">
          <div class="ident-suspect-title">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
            Suspect Reference IDs
            <span class="ident-suspect-count" id="identSuspectCount">0</span>
          </div>
          <button class="ident-suspect-clear-btn" id="identSuspectClearBtn" onclick="clearAllIdentificationSuspects()" style="display:none;">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/></svg>
            Clear
          </button>
        </div>
        <div class="ident-suspect-body">
          <div class="ident-suspect-input-row">
            <input type="text" class="input-field" id="identSuspectInput" placeholder="Enter suspect Reference ID" onkeydown="if(event.key==='Enter'){event.preventDefault();addIdentificationSuspect();}">
            <button class="ident-suspect-add-btn" onclick="addIdentificationSuspect()">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
              Add
            </button>
          </div>
          <div class="ident-suspect-paste-hint" id="identSuspectPasteHint">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="8" y="2" width="8" height="4" rx="1" ry="1"/><path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"/></svg>
            <kbd>Ctrl+V</kbd> to bulk paste — IDs separated by commas, spaces, or new lines are auto-split
          </div>
          <!-- Staging area for bulk paste preview -->
          <div class="suspect-staging" id="suspectStagingArea">
            <div class="suspect-staging-header">
              <div class="suspect-staging-title">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="8" y="2" width="8" height="4" rx="1" ry="1"/><path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"/></svg>
                Pasted IDs — Review before adding
              </div>
              <span class="suspect-staging-count" id="stagingCount">0</span>
            </div>
            <div class="suspect-staging-body" id="stagingChipsContainer"></div>
            <div class="suspect-staging-footer">
              <div class="suspect-staging-info" id="stagingInfo"></div>
              <div class="suspect-staging-actions">
                <button class="staging-cancel-btn" onclick="cancelSuspectStaging()">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
                  Cancel
                </button>
                <button class="staging-confirm-btn" id="stagingConfirmBtn" onclick="confirmSuspectStaging()">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
                  Add All
                </button>
              </div>
            </div>
          </div>
          <div id="identSuspectBatchInfo"></div>
          <div class="validation-msg" id="identSuspect-error">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="12" height="12"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
            <span id="identSuspect-error-text"></span>
          </div>
          <div id="identSuspectList">
            <!-- Injected by JS -->
          </div>
        </div>
      </div>
    </div>
  </div>

  <div id="biometrics-identification">
    <!-- Injected by JS -->
  </div>
</div>
