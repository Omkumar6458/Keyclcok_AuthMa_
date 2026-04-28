package com.magicalid.abis.services;

import com.magicalid.abis.models.Applicant;
import com.magicalid.abis.models.BiometricData;

/**
 * Business logic service for enrollment operations.
 * In production, this would persist data to a database.
 */
public class EnrollmentService {

    /**
     * Validates that an enrollment submission meets minimum requirements.
     * @param applicant the applicant demographic data
     * @param biometrics the biometric capture data
     * @return null if valid, or an error message string
     */
    public String validateEnrollment(Applicant applicant, BiometricData biometrics) {
        if (applicant.getApplicantId() == null || applicant.getApplicantId().trim().isEmpty()) {
            return "Applicant ID is required";
        }
        if (biometrics.getFilledCount() == 0) {
            return "At least one biometric capture is required";
        }
        return null;
    }

    /**
     * Processes the enrollment submission.
     * @param applicant demographic data
     * @param biometrics biometric data
     * @return a status message
     */
    public String processEnrollment(Applicant applicant, BiometricData biometrics) {
        // In a real system, this would:
        // 1. Persist applicant data to database
        // 2. Store biometric templates
        // 3. Run quality checks
        // 4. Return enrollment reference
        return "Enrollment submitted successfully for Applicant ID: " + applicant.getApplicantId();
    }
}
