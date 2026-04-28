<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

      <!-- ==================== ENROLLMENT TAB (Merged with Demographic) ==================== -->
      <div class="tab-pane" id="tab-enrollment">

        <!-- Request Type -->
        <div class="demo-section" style="margin-bottom:16px;">
          <div class="demo-row cols-2">
            <div class="demo-field">
              <label class="input-label">Request Type</label>
              <div class="demo-request-type">
                <label class="demo-radio">
                  <input type="radio" name="requestType" value="insert" checked onchange="state.demographic.requestType=this.value">
                  New
                </label>
                <label class="demo-radio">
                  <input type="radio" name="requestType" value="update" onchange="state.demographic.requestType=this.value">
                  Modify
                </label>
              </div>
            </div>
          </div>
        </div>

        <!-- Group & Applicant ID -->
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
            <label class="input-label">Applicant ID <span style="color:var(--danger)">*</span></label>
            <div class="input-wrapper">
              <input type="text" class="input-field input-field-icon" id="applicantId" placeholder="Auto-generated or enter manually" oninput="state.demographic.applicantId=this.value" value="${applicantId}">
              <button class="input-icon-btn tooltip-trigger" onclick="copyField('applicantId')" aria-label="Copy Applicant ID">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="9" width="13" height="13" rx="2"/><path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"/></svg>
                <span class="tooltip-text">Copy Applicant ID</span>
              </button>
            </div>
            <div class="validation-msg" id="applicantId-error">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="12" height="12"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
              Applicant ID is required
            </div>
          </div>
        </div>

        <!-- ===== ACCORDION: Applicant Information ===== -->
        <div class="accordion-section expanded" id="accordion-applicant" data-accordion="applicant">
          <div class="accordion-header" onclick="toggleAccordion('applicant')" role="button" tabindex="0" onkeydown="if(event.key==='Enter'||event.key===' '){event.preventDefault();toggleAccordion('applicant')}">
            <div class="accordion-header-left">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
              <span class="accordion-title">Applicant Information</span>
              <span class="accordion-badge" id="badge-applicant">0 filled</span>
            </div>
            <div class="accordion-header-right">
              <button class="demo-clear-btn" onclick="event.stopPropagation();clearDemographic()" style="margin-right:4px;">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/></svg>
                Clear
              </button>
              <svg class="accordion-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"/></svg>
            </div>
          </div>
          <div class="accordion-body">
            <div class="accordion-body-inner">
              <!-- Personal Details -->
              <div class="demo-section">
                <div class="demo-section-title">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                  Personal Details
                </div>
                <div class="demo-row cols-3">
                  <div class="demo-field"><label class="input-label">First Name</label><input type="text" class="input-field" placeholder="First Name" oninput="state.demographic.firstName=this.value;updateAccordionBadge('applicant')" id="demo-firstName"></div>
                  <div class="demo-field"><label class="input-label">Middle Name</label><input type="text" class="input-field" placeholder="Middle Name" oninput="state.demographic.middleName=this.value;updateAccordionBadge('applicant')" id="demo-middleName"></div>
                  <div class="demo-field"><label class="input-label">Last Name</label><input type="text" class="input-field" placeholder="Last Name" oninput="state.demographic.lastName=this.value;updateAccordionBadge('applicant')" id="demo-lastName"></div>
                </div>
                <div class="demo-row cols-3">
                  <div class="demo-field"><label class="input-label">Given Names</label><input type="text" class="input-field" placeholder="Given Names" oninput="state.demographic.givenNames=this.value;updateAccordionBadge('applicant')" id="demo-givenNames"></div>
                  <div class="demo-field"><label class="input-label">Nick Name</label><input type="text" class="input-field" placeholder="Nick Name" oninput="state.demographic.nickName=this.value;updateAccordionBadge('applicant')" id="demo-nickName"></div>
                  <div class="demo-field"><label class="input-label">Spouse Name</label><input type="text" class="input-field" placeholder="Spouse Name" oninput="state.demographic.spouseName=this.value;updateAccordionBadge('applicant')" id="demo-spouseName"></div>
                </div>
                <div class="demo-row cols-2">
                  <div class="demo-field">
                    <label class="input-label">Date of Birth</label>
                    <div class="datepicker-wrapper" id="dobDatepickerWrapper">
                      <input type="text" class="input-field" placeholder="dd/mm/yyyy" readonly id="demo-dateOfBirth">
                      <button type="button" class="datepicker-icon" onclick="toggleDatepicker('dobDatepicker')" aria-label="Open calendar">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                      </button>
                      <div class="datepicker-popup" id="dobDatepicker">
                        <div class="dp-header">
                          <button class="dp-month-year-btn" onclick="toggleMonthYearSelector('dobDatepicker')">
                            <span class="dp-month-year-label"></span>
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"/></svg>
                          </button>
                          <div class="dp-nav-btns">
                            <button class="dp-nav-btn" onclick="navigateMonth('dobDatepicker', -1)" title="Previous month">
                              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="15 18 9 12 15 6"/></svg>
                            </button>
                            <button class="dp-nav-btn" onclick="navigateMonth('dobDatepicker', 1)" title="Next month">
                              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 18 15 12 9 6"/></svg>
                            </button>
                          </div>
                        </div>
                        <div class="dp-weekdays">
                          <span class="dp-weekday">Mo</span><span class="dp-weekday">Tu</span><span class="dp-weekday">We</span><span class="dp-weekday">Th</span><span class="dp-weekday">Fr</span><span class="dp-weekday">Sa</span><span class="dp-weekday">Su</span>
                        </div>
                        <div class="dp-days"></div>
                        <div class="dp-footer">
                          <button class="dp-footer-btn clear-btn" onclick="clearDatepicker('dobDatepicker')">Clear</button>
                          <button class="dp-footer-btn today-btn" onclick="goToToday('dobDatepicker')">Today</button>
                        </div>
                        <!-- Month/Year Selector -->
                        <div class="dp-selector-overlay" id="dobDatepicker-selector">
                          <div class="dp-selector-header">
                            <span class="dp-selector-title">Select Month &amp; Year</span>
                            <button class="dp-selector-close" onclick="closeMonthYearSelector('dobDatepicker')">
                              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
                            </button>
                          </div>
                          <div class="dp-year-nav">
                            <button class="dp-nav-btn dp-nav-prev" onclick="navigateSelectorStep('dobDatepicker', -1)">
                              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="15 18 9 12 15 6"/></svg>
                            </button>
                            <span class="dp-year-nav-label dp-year-clickable" onclick="toggleSelectorYearView('dobDatepicker')"></span>
                            <button class="dp-nav-btn dp-nav-next" onclick="navigateSelectorStep('dobDatepicker', 1)">
                              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 18 15 12 9 6"/></svg>
                            </button>
                          </div>
                          <div class="dp-months-grid"></div>
                          <div class="dp-years-grid" style="display:none;"></div>
                        </div>
                      </div>
                    </div>
                  </div>
                  <div class="demo-field"><label class="input-label">Place of Birth</label><input type="text" class="input-field" placeholder="Place of Birth" oninput="state.demographic.placeOfBirth=this.value;updateAccordionBadge('applicant')" id="demo-placeOfBirth"></div>
                </div>
                <div class="demo-row cols-2">
                  <div class="demo-field"><label class="input-label">Gender</label><select class="input-field" onchange="state.demographic.gender=this.value;updateAccordionBadge('applicant')" id="demo-gender"><option value="" disabled selected>Select Gender</option><option value="male">Male</option><option value="female">Female</option><option value="other">Other</option></select></div>
                  <div class="demo-field"><label class="input-label">Mobile Number</label><input type="tel" class="input-field" placeholder="Mobile Number" oninput="state.demographic.mobileNumber=this.value;updateAccordionBadge('applicant')" id="demo-mobileNumber"></div>
                </div>
                <div class="demo-row cols-2">
                  <div class="demo-field"><label class="input-label">Marital Status</label><select class="input-field" onchange="state.demographic.maritalStatus=this.value;updateAccordionBadge('applicant')" id="demo-maritalStatus"><option value="" disabled selected>Select Status</option><option value="single">Single</option><option value="married">Married</option><option value="divorced">Divorced</option><option value="widowed">Widowed</option></select></div>
                  <div class="demo-field"><label class="input-label">Telephone No.</label><input type="tel" class="input-field" placeholder="Telephone No." oninput="state.demographic.telephoneNo=this.value;updateAccordionBadge('applicant')" id="demo-telephoneNo"></div>
                </div>
                <div class="demo-row cols-2">
                  <div class="demo-field"><label class="input-label">Mother Name</label><input type="text" class="input-field" placeholder="Mother Name" oninput="state.demographic.motherName=this.value;updateAccordionBadge('applicant')" id="demo-motherName"></div>
                  <div class="demo-field"><label class="input-label">Father Name</label><input type="text" class="input-field" placeholder="Father Name" oninput="state.demographic.fatherName=this.value;updateAccordionBadge('applicant')" id="demo-fatherName"></div>
                </div>
              </div>
              <div class="demo-divider"></div>
              <!-- Current Address -->
              <div class="demo-section">
                <div class="demo-section-title"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg> Current Address</div>
                <div class="demo-row cols-3">
                  <div class="demo-field"><label class="input-label">City</label><input type="text" class="input-field" placeholder="City" oninput="state.demographic.city=this.value;syncIfSameAddress();updateAccordionBadge('applicant')" id="demo-city"></div>
                  <div class="demo-field"><label class="input-label">State</label><input type="text" class="input-field" placeholder="State" oninput="state.demographic.state=this.value;syncIfSameAddress();updateAccordionBadge('applicant')" id="demo-state"></div>
                  <div class="demo-field"><label class="input-label">Country</label><input type="text" class="input-field" placeholder="Country" oninput="state.demographic.country=this.value;syncIfSameAddress();updateAccordionBadge('applicant')" id="demo-country"></div>
                </div>
                <div class="demo-row cols-1">
                  <div class="demo-field"><label class="input-label">Address</label><textarea class="input-field" placeholder="Full Address" oninput="state.demographic.address=this.value;syncIfSameAddress();updateAccordionBadge('applicant')" id="demo-address"></textarea></div>
                </div>
              </div>
              <div class="demo-divider"></div>
              <!-- Permanent Address -->
              <div class="demo-section">
                <div style="display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:10px;margin-bottom:14px;padding-bottom:10px;border-bottom:1px solid var(--border-1);">
                  <div class="demo-section-title" style="margin-bottom:0;padding-bottom:0;border-bottom:none;"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg> Permanent Address</div>
                  <label class="demo-checkbox"><input type="checkbox" id="sameAsCurrentAddr" onchange="toggleSameAsCurrentAddress(this.checked)"> Same as Current Address</label>
                </div>
                <div class="demo-row cols-3">
                  <div class="demo-field"><label class="input-label">Permanent City</label><input type="text" class="input-field" placeholder="Permanent City" oninput="state.demographic.permanentCity=this.value;updateAccordionBadge('applicant')" id="demo-permanentCity"></div>
                  <div class="demo-field"><label class="input-label">Permanent State</label><input type="text" class="input-field" placeholder="Permanent State" oninput="state.demographic.permanentState=this.value;updateAccordionBadge('applicant')" id="demo-permanentState"></div>
                  <div class="demo-field"><label class="input-label">Permanent Country</label><input type="text" class="input-field" placeholder="Permanent Country" oninput="state.demographic.permanentCountry=this.value;updateAccordionBadge('applicant')" id="demo-permanentCountry"></div>
                </div>
                <div class="demo-row cols-1">
                  <div class="demo-field"><label class="input-label">Permanent Address</label><textarea class="input-field" placeholder="Full Permanent Address" oninput="state.demographic.permanentAddress=this.value;updateAccordionBadge('applicant')" id="demo-permanentAddress"></textarea></div>
                </div>
              </div>
              <div class="demo-divider"></div>
              <!-- Physical Attributes -->
              <div class="demo-section">
                <div class="demo-section-title"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 10h.01"/><path d="M15 10h.01"/><path d="M9.5 15a3.5 3.5 0 0 0 5 0"/><circle cx="12" cy="12" r="10"/></svg> Physical Attributes</div>
                <div class="demo-row cols-2">
                  <div class="demo-field"><label class="input-label">Height (cm)</label><input type="number" class="input-field" placeholder="Height in cm" oninput="state.demographic.height=this.value;updateAccordionBadge('applicant')" id="demo-height"></div>
                  <div class="demo-field"><label class="input-label">Weight (kg)</label><input type="number" class="input-field" placeholder="Weight in kg" oninput="state.demographic.weight=this.value;updateAccordionBadge('applicant')" id="demo-weight"></div>
                </div>
                <div class="demo-row cols-2">
                  <div class="demo-field"><label class="input-label">Eyes Color</label><input type="text" class="input-field" placeholder="Eyes Color" oninput="state.demographic.eyesColor=this.value;updateAccordionBadge('applicant')" id="demo-eyesColor"></div>
                  <div class="demo-field"><label class="input-label">Hair Color</label><input type="text" class="input-field" placeholder="Hair Color" oninput="state.demographic.hairColor=this.value;updateAccordionBadge('applicant')" id="demo-hairColor"></div>
                </div>
                <div class="demo-row cols-2">
                  <div class="demo-field"><label class="input-label">Voice</label><input type="text" class="input-field" placeholder="Voice Description" oninput="state.demographic.voice=this.value;updateAccordionBadge('applicant')" id="demo-voice"></div>
                  <div class="demo-field"><label class="input-label">Face Features</label><input type="text" class="input-field" placeholder="Face Features" oninput="state.demographic.faceFeatures=this.value;updateAccordionBadge('applicant')" id="demo-faceFeatures"></div>
                </div>
              </div>
              <div class="demo-divider"></div>
              <!-- Distinguishing Marks -->
              <div class="demo-section">
                <div class="demo-section-title"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/></svg> Distinguishing Marks &amp; Notes</div>
                <div class="demo-row cols-3">
                  <div class="demo-field"><label class="input-label">Face Marks</label><input type="text" class="input-field" placeholder="Face Marks" oninput="state.demographic.faceMarks=this.value;updateAccordionBadge('applicant')" id="demo-faceMarks"></div>
                  <div class="demo-field"><label class="input-label">Torso Marks</label><input type="text" class="input-field" placeholder="Torso Marks" oninput="state.demographic.torsoMarks=this.value;updateAccordionBadge('applicant')" id="demo-torsoMarks"></div>
                  <div class="demo-field"><label class="input-label">Limbs Marks</label><input type="text" class="input-field" placeholder="Limbs Marks" oninput="state.demographic.limbsMarks=this.value;updateAccordionBadge('applicant')" id="demo-limbsMarks"></div>
                </div>
                <div class="demo-row cols-1">
                  <div class="demo-field"><label class="input-label">Other Notes</label><textarea class="input-field" placeholder="Any other notes or remarks" oninput="state.demographic.otherNotes=this.value;updateAccordionBadge('applicant')" id="demo-otherNotes"></textarea></div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- ===== ACCORDION: Fingerprints ===== -->
        <div class="accordion-section" id="accordion-fingerprints" data-accordion="fingerprints">
          <div class="accordion-header" onclick="toggleAccordion('fingerprints')" role="button" tabindex="0" onkeydown="if(event.key==='Enter'||event.key===' '){event.preventDefault();toggleAccordion('fingerprints')}">
            <div class="accordion-header-left">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M2 12C2 6.5 6.5 2 12 2a10 10 0 0 1 8 4"/><path d="M5 19.5C5.5 18 6 15 6 12c0-3.3 2.7-6 6-6 1.8 0 3.4.8 4.5 2"/><path d="M12 10a2 2 0 0 0-2 2c0 3-1.5 6-3 7.5"/><path d="M14 12c0 2.5-.5 5-2 7"/><path d="M17.5 8A6 6 0 0 1 18 12c0 2-1 4-2 5.5"/><path d="M22 12c0 2-.5 4-1 5.5"/></svg>
              <span class="accordion-title">Fingerprints</span>
              <span class="accordion-badge" id="badge-fingerprints">0/10</span>
            </div>
            <div class="accordion-header-right">
              <button class="demo-clear-btn" onclick="event.stopPropagation();clearSection('fingerprints')" style="margin-right:4px;">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/></svg>
                Clear
              </button>
              <svg class="accordion-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"/></svg>
            </div>
          </div>
          <div class="accordion-body">
            <div class="accordion-body-inner" id="accordion-body-fingerprints">
              <!-- Injected by JS -->
            </div>
          </div>
        </div>

        <!-- ===== ACCORDION: Iris ===== -->
        <div class="accordion-section" id="accordion-iris" data-accordion="iris">
          <div class="accordion-header" onclick="toggleAccordion('iris')" role="button" tabindex="0" onkeydown="if(event.key==='Enter'||event.key===' '){event.preventDefault();toggleAccordion('iris')}">
            <div class="accordion-header-left">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
              <span class="accordion-title">Iris</span>
              <span class="accordion-badge" id="badge-iris">0/2</span>
            </div>
            <div class="accordion-header-right">
              <button class="demo-clear-btn" onclick="event.stopPropagation();clearSection('iris')" style="margin-right:4px;">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/></svg>
                Clear
              </button>
              <svg class="accordion-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"/></svg>
            </div>
          </div>
          <div class="accordion-body">
            <div class="accordion-body-inner" id="accordion-body-iris">
              <!-- Injected by JS -->
            </div>
          </div>
        </div>

        <!-- ===== ACCORDION: Face ===== -->
        <div class="accordion-section" id="accordion-face" data-accordion="face">
          <div class="accordion-header" onclick="toggleAccordion('face')" role="button" tabindex="0" onkeydown="if(event.key==='Enter'||event.key===' '){event.preventDefault();toggleAccordion('face')}">
            <div class="accordion-header-left">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M9 10h.01"/><path d="M15 10h.01"/><path d="M9.5 15a3.5 3.5 0 0 0 5 0"/><circle cx="12" cy="12" r="10"/></svg>
              <span class="accordion-title">Face</span>
              <span class="accordion-badge" id="badge-face">0/3</span>
            </div>
            <div class="accordion-header-right">
              <button class="demo-clear-btn" onclick="event.stopPropagation();clearSection('face')" style="margin-right:4px;">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/></svg>
                Clear
              </button>
              <svg class="accordion-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"/></svg>
            </div>
          </div>
          <div class="accordion-body">
            <div class="accordion-body-inner" id="accordion-body-face">
              <!-- Injected by JS -->
            </div>
          </div>
        </div>
      </div>
