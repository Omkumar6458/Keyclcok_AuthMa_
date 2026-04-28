<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!-- Payload Preview Overlay -->
<div class="payload-overlay" id="payloadOverlay" onclick="if(event.target===this)closePayload()">
  <div class="payload-panel">
    <div class="payload-header">
      <div class="payload-title">&#128230; Request Payload Preview</div>
      <div class="payload-actions">
        <button class="btn btn-ghost" onclick="closePayload()" style="padding:7px 14px;font-size:12px;">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" width="14" height="14"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
          Close
        </button>
      </div>
    </div>
    <div class="payload-body">
      <!-- Left: Request JSON -->
      <div class="payload-json-col">
        <div class="payload-card" style="flex:1;">
          <div class="payload-card-header">
            <div class="payload-card-title">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="16 18 22 12 16 6"/><polyline points="8 6 2 12 8 18"/></svg>
              Request JSON
            </div>
            <button class="payload-card-copy" id="copyReqBtn" onclick="copyPayloadJSON()">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="9" width="13" height="13" rx="2"/><path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"/></svg>
              <span>Copy</span>
            </button>
          </div>
          <div class="payload-card-body">
            <div class="json-block" id="jsonBlock"></div>
          </div>
        </div>
      </div>
      <!-- Right: Summary + Response -->
      <div class="payload-summary-col">
        <!-- Summary Card -->
        <div class="payload-card summary-section">
          <div class="payload-card-header">
            <div class="payload-card-title">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/></svg>
              Summary
            </div>
          </div>
          <div class="payload-card-body">
            <div id="summaryContent"></div>
          </div>
        </div>
        <!-- Response Card -->
        <div class="payload-card response-section">
          <div class="payload-card-header">
            <div class="payload-card-title">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>
              Response
            </div>
            <button class="payload-card-copy" id="copyResBtn" onclick="copyResponseJSON()" style="opacity:0.4;pointer-events:none;">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="9" width="13" height="13" rx="2"/><path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"/></svg>
              <span>Copy</span>
            </button>
          </div>
          <div class="payload-card-body" id="responseCardBody">
            <div class="response-loader">
              <div class="response-spinner"></div>
              <div class="response-loader-text">Waiting for response...</div>
              <div class="response-loader-sub">Backend not connected</div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- Toast -->
<div class="toast" id="toast">
  <svg viewBox="0 0 24 24" fill="none" stroke="var(--success)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
  <span id="toastText">All cleared!</span>
</div>

<!-- Hidden file inputs -->
<input type="file" id="fileInput" accept=".png,.jpg,.jpeg,.bmp" style="display:none">
