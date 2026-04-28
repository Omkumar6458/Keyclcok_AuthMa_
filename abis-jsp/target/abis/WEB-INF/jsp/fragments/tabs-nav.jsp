<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!-- Tabs Navigation -->
<div class="tabs-container">
  <button class="tab-btn<c:if test="${activeTab == 'dashboard'}"> active</c:if>" data-tab="dashboard" onclick="switchTab('dashboard')" aria-selected="${activeTab == 'dashboard'}">
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>
    Status
  </button>
  <button class="tab-btn<c:if test="${activeTab == 'enrollment'}"> active</c:if>" data-tab="enrollment" onclick="switchTab('enrollment')">
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><line x1="19" y1="8" x2="19" y2="14"/><line x1="22" y1="11" x2="16" y2="11"/></svg>
    Enrollment
  </button>
  <button class="tab-btn<c:if test="${activeTab == 'identification'}"> active</c:if>" data-tab="identification" onclick="switchTab('identification')">
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
    Identification
  </button>
  <button class="tab-btn<c:if test="${activeTab == 'verification'}"> active</c:if>" data-tab="verification" onclick="switchTab('verification')">
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>
    Verification
  </button>
  <button class="tab-btn<c:if test="${activeTab == 'delete'}"> active</c:if>" data-tab="delete" onclick="switchTab('delete')">
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/><line x1="10" y1="11" x2="10" y2="17"/><line x1="14" y1="11" x2="14" y2="17"/></svg>
    Delete
  </button>
</div>
