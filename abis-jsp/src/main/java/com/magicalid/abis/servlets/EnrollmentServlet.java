package com.magicalid.abis.servlets;

import com.magicalid.abis.models.Applicant;
import com.magicalid.abis.models.BiometricData;
import com.magicalid.abis.services.EnrollmentService;
import com.magicalid.abis.utils.UUIDGenerator;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Handles Enrollment tab.
 * GET  /app/enrollment  → renders main.jsp with enrollment tab, generates applicant ID
 * POST /app/enrollment  → processes enrollment form → PRG redirect
 */
public class EnrollmentServlet extends HttpServlet {

    private final EnrollmentService enrollmentService = new EnrollmentService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Generate a new applicant ID if not already in session
        String applicantId = (String) session.getAttribute("applicantId");
        if (applicantId == null || applicantId.isEmpty()) {
            applicantId = UUIDGenerator.generate();
            session.setAttribute("applicantId", applicantId);
        }

        request.setAttribute("activeTab", "enrollment");
        request.setAttribute("applicantId", applicantId);
        request.setAttribute("group", session.getAttribute("group"));

        // Pass any flash messages from POST redirect
        String successMsg = (String) session.getAttribute("enrollmentSuccess");
        String errorMsg = (String) session.getAttribute("enrollmentError");
        if (successMsg != null) {
            request.setAttribute("successMessage", successMsg);
            session.removeAttribute("enrollmentSuccess");
        }
        if (errorMsg != null) {
            request.setAttribute("errorMessage", errorMsg);
            session.removeAttribute("enrollmentError");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/main.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Build Applicant model from form parameters
        Applicant applicant = new Applicant();
        applicant.setRequestType(request.getParameter("requestType"));
        applicant.setGroup((String) session.getAttribute("group"));
        applicant.setApplicantId(request.getParameter("applicantId"));
        applicant.setFirstName(request.getParameter("firstName"));
        applicant.setMiddleName(request.getParameter("middleName"));
        applicant.setLastName(request.getParameter("lastName"));
        applicant.setGivenNames(request.getParameter("givenNames"));
        applicant.setNickName(request.getParameter("nickName"));
        applicant.setSpouseName(request.getParameter("spouseName"));
        applicant.setDateOfBirth(request.getParameter("dateOfBirth"));
        applicant.setPlaceOfBirth(request.getParameter("placeOfBirth"));
        applicant.setGender(request.getParameter("gender"));
        applicant.setMobileNumber(request.getParameter("mobileNumber"));
        applicant.setMaritalStatus(request.getParameter("maritalStatus"));
        applicant.setTelephoneNo(request.getParameter("telephoneNo"));
        applicant.setMotherName(request.getParameter("motherName"));
        applicant.setFatherName(request.getParameter("fatherName"));
        applicant.setCity(request.getParameter("city"));
        applicant.setState(request.getParameter("state"));
        applicant.setCountry(request.getParameter("country"));
        applicant.setAddress(request.getParameter("address"));
        applicant.setSameAsCurrentAddress("on".equals(request.getParameter("sameAsCurrentAddress")));
        applicant.setPermanentCity(request.getParameter("permanentCity"));
        applicant.setPermanentState(request.getParameter("permanentState"));
        applicant.setPermanentCountry(request.getParameter("permanentCountry"));
        applicant.setPermanentAddress(request.getParameter("permanentAddress"));
        applicant.setHeight(request.getParameter("height"));
        applicant.setWeight(request.getParameter("weight"));
        applicant.setEyesColor(request.getParameter("eyesColor"));
        applicant.setHairColor(request.getParameter("hairColor"));
        applicant.setVoice(request.getParameter("voice"));
        applicant.setFaceFeatures(request.getParameter("faceFeatures"));
        applicant.setFaceMarks(request.getParameter("faceMarks"));
        applicant.setTorsoMarks(request.getParameter("torsoMarks"));
        applicant.setLimbsMarks(request.getParameter("limbsMarks"));
        applicant.setOtherNotes(request.getParameter("otherNotes"));

        // Biometric data is handled client-side via JS and sent as JSON
        // In a full implementation, we'd parse multipart form data here
        BiometricData biometrics = new BiometricData();

        // Validate
        String validationError = enrollmentService.validateEnrollment(applicant, biometrics);
        if (validationError != null) {
            session.setAttribute("enrollmentError", validationError);
        } else {
            String result = enrollmentService.processEnrollment(applicant, biometrics);
            session.setAttribute("enrollmentSuccess", result);
            // Generate new applicant ID for next enrollment
            session.setAttribute("applicantId", UUIDGenerator.generate());
        }

        // PRG: redirect back to enrollment page
        response.sendRedirect(request.getContextPath() + "/app/enrollment");
    }
}
