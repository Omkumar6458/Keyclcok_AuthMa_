package com.magicalid.abis.models;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import java.io.Serializable;

/**
 * Model representing an applicant's demographic data.
 * Maps to all fields in the Enrollment form.
 */
public class Applicant implements Serializable {

    private static final long serialVersionUID = 1L;

    // --- Header fields ---
    private String requestType;       // "insert" or "update"
    private String group;             // locked to "default"

    @NotBlank(message = "Applicant ID is required")
    private String applicantId;

    // --- Personal Details ---
    @Size(max = 100)
    private String firstName;

    @Size(max = 100)
    private String middleName;

    @Size(max = 100)
    private String lastName;

    @Size(max = 200)
    private String givenNames;

    @Size(max = 100)
    private String nickName;

    @Size(max = 100)
    private String spouseName;

    private String dateOfBirth;       // dd/mm/yyyy format
    private String placeOfBirth;
    private String gender;            // "Male", "Female", "Other"
    private String mobileNumber;

    // --- Family Information ---
    private String maritalStatus;
    private String telephoneNo;
    private String motherName;
    private String fatherName;

    // --- Address Information ---
    private String city;
    private String state;
    private String country;
    private String address;

    private boolean sameAsCurrentAddress;
    private String permanentCity;
    private String permanentState;
    private String permanentCountry;
    private String permanentAddress;

    // --- Physical Features ---
    private String height;
    private String weight;
    private String eyesColor;
    private String hairColor;
    private String voice;
    private String faceFeatures;

    // --- Marks & Notes ---
    private String faceMarks;
    private String torsoMarks;
    private String limbsMarks;
    private String otherNotes;

    public Applicant() {
        this.requestType = "insert";
        this.group = "default";
    }

    // --- Getters and Setters ---

    public String getRequestType() { return requestType; }
    public void setRequestType(String requestType) { this.requestType = requestType; }

    public String getGroup() { return group; }
    public void setGroup(String group) { this.group = group; }

    public String getApplicantId() { return applicantId; }
    public void setApplicantId(String applicantId) { this.applicantId = applicantId; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getMiddleName() { return middleName; }
    public void setMiddleName(String middleName) { this.middleName = middleName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getGivenNames() { return givenNames; }
    public void setGivenNames(String givenNames) { this.givenNames = givenNames; }

    public String getNickName() { return nickName; }
    public void setNickName(String nickName) { this.nickName = nickName; }

    public String getSpouseName() { return spouseName; }
    public void setSpouseName(String spouseName) { this.spouseName = spouseName; }

    public String getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(String dateOfBirth) { this.dateOfBirth = dateOfBirth; }

    public String getPlaceOfBirth() { return placeOfBirth; }
    public void setPlaceOfBirth(String placeOfBirth) { this.placeOfBirth = placeOfBirth; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getMobileNumber() { return mobileNumber; }
    public void setMobileNumber(String mobileNumber) { this.mobileNumber = mobileNumber; }

    public String getMaritalStatus() { return maritalStatus; }
    public void setMaritalStatus(String maritalStatus) { this.maritalStatus = maritalStatus; }

    public String getTelephoneNo() { return telephoneNo; }
    public void setTelephoneNo(String telephoneNo) { this.telephoneNo = telephoneNo; }

    public String getMotherName() { return motherName; }
    public void setMotherName(String motherName) { this.motherName = motherName; }

    public String getFatherName() { return fatherName; }
    public void setFatherName(String fatherName) { this.fatherName = fatherName; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public String getState() { return state; }
    public void setState(String state) { this.state = state; }

    public String getCountry() { return country; }
    public void setCountry(String country) { this.country = country; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public boolean isSameAsCurrentAddress() { return sameAsCurrentAddress; }
    public void setSameAsCurrentAddress(boolean sameAsCurrentAddress) { this.sameAsCurrentAddress = sameAsCurrentAddress; }

    public String getPermanentCity() { return permanentCity; }
    public void setPermanentCity(String permanentCity) { this.permanentCity = permanentCity; }

    public String getPermanentState() { return permanentState; }
    public void setPermanentState(String permanentState) { this.permanentState = permanentState; }

    public String getPermanentCountry() { return permanentCountry; }
    public void setPermanentCountry(String permanentCountry) { this.permanentCountry = permanentCountry; }

    public String getPermanentAddress() { return permanentAddress; }
    public void setPermanentAddress(String permanentAddress) { this.permanentAddress = permanentAddress; }

    public String getHeight() { return height; }
    public void setHeight(String height) { this.height = height; }

    public String getWeight() { return weight; }
    public void setWeight(String weight) { this.weight = weight; }

    public String getEyesColor() { return eyesColor; }
    public void setEyesColor(String eyesColor) { this.eyesColor = eyesColor; }

    public String getHairColor() { return hairColor; }
    public void setHairColor(String hairColor) { this.hairColor = hairColor; }

    public String getVoice() { return voice; }
    public void setVoice(String voice) { this.voice = voice; }

    public String getFaceFeatures() { return faceFeatures; }
    public void setFaceFeatures(String faceFeatures) { this.faceFeatures = faceFeatures; }

    public String getFaceMarks() { return faceMarks; }
    public void setFaceMarks(String faceMarks) { this.faceMarks = faceMarks; }

    public String getTorsoMarks() { return torsoMarks; }
    public void setTorsoMarks(String torsoMarks) { this.torsoMarks = torsoMarks; }

    public String getLimbsMarks() { return limbsMarks; }
    public void setLimbsMarks(String limbsMarks) { this.limbsMarks = limbsMarks; }

    public String getOtherNotes() { return otherNotes; }
    public void setOtherNotes(String otherNotes) { this.otherNotes = otherNotes; }

    /**
     * Counts how many demographic fields have been filled in.
     */
    public int getFilledFieldCount() {
        int count = 0;
        String[] fields = {
            firstName, middleName, lastName, givenNames, nickName, spouseName,
            dateOfBirth, placeOfBirth, gender, mobileNumber,
            maritalStatus, telephoneNo, motherName, fatherName,
            city, state, country, address,
            permanentCity, permanentState, permanentCountry, permanentAddress,
            height, weight, eyesColor, hairColor, voice, faceFeatures,
            faceMarks, torsoMarks, limbsMarks, otherNotes
        };
        for (String f : fields) {
            if (f != null && !f.trim().isEmpty()) count++;
        }
        return count;
    }

    public int getTotalFieldCount() {
        return 32;
    }
}
