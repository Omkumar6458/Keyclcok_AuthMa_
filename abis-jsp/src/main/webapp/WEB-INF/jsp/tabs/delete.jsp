<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- ==================== DELETE TAB ==================== -->
<div class="tab-pane" id="tab-delete">
  <div class="delete-container">
    <!-- Group & Reference ID — same layout as other tabs -->
    <div class="delete-top-section">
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
        <div class="delete-ref-wrapper">
          <input type="text" class="input-field" id="deleteRefInput" placeholder="Enter Reference ID" onkeydown="if(event.key==='Enter'){event.preventDefault();addDeleteEntryFromInput();}">
          <button class="delete-add-inline-btn" onclick="addDeleteEntryFromInput()">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
            Add
          </button>
        </div>
        <div class="validation-msg" id="delete-error">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="12" height="12"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
          <span id="delete-error-text">At least one Reference ID is required</span>
        </div>
      </div>
    </div>

    <!-- Paste hint & staging — full width outside the top-section grid -->
    <div class="ident-suspect-paste-hint" id="deletePasteHint">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="8" y="2" width="8" height="4" rx="1" ry="1"/><path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"/></svg>
      <kbd>Ctrl+V</kbd> to bulk paste — IDs separated by commas, spaces, or new lines are auto-split
    </div>
    <!-- Staging area for bulk paste preview -->
    <div class="suspect-staging" id="deleteStagingArea">
      <div class="suspect-staging-header">
        <div class="suspect-staging-title">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="8" y="2" width="8" height="4" rx="1" ry="1"/><path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"/></svg>
          Pasted IDs — Review before adding
        </div>
        <span class="suspect-staging-count" id="deleteStagingCount">0</span>
      </div>
      <div class="suspect-staging-body" id="deleteStagingChipsContainer"></div>
      <div class="suspect-staging-footer">
        <div class="suspect-staging-info" id="deleteStagingInfo"></div>
        <div class="suspect-staging-actions">
          <button class="staging-cancel-btn" onclick="cancelDeleteStaging()">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
            Cancel
          </button>
          <button class="staging-confirm-btn" id="deleteStagingConfirmBtn" onclick="confirmDeleteStaging()">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
            Add All
          </button>
        </div>
      </div>
    </div>
    <div id="deleteBatchInfo"></div>

    <!-- Queued Reference IDs -->
    <div class="delete-queue-section">
      <div class="delete-queue-header">
        <div class="delete-queue-title">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/><line x1="10" y1="11" x2="10" y2="17"/><line x1="14" y1="11" x2="14" y2="17"/></svg>
          Queued for Deletion
          <span class="delete-queue-count" id="deleteQueueCount">0</span>
        </div>
        <button class="delete-clear-all-btn" id="deleteClearAllBtn" onclick="clearAllDeleteEntries()" style="display:none;">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/></svg>
          Clear All
        </button>
      </div>
      <div id="deleteQueueList">
        <!-- Injected by JS -->
      </div>
    </div>
  </div>
</div>
