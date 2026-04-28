package com.magicalid.abis.models;

import java.io.Serializable;
import java.util.HashMap;
import java.util.Map;

/**
 * Model holding biometric capture state for fingerprints, iris, and face.
 * Stores Base64-encoded image data and metadata per slot.
 */
public class BiometricData implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * Represents a single biometric capture (one finger, one iris, one face angle).
     */
    public static class CaptureSlot implements Serializable {
        private static final long serialVersionUID = 1L;

        private String base64Data;
        private String filename;
        private String size;
        private String extension;

        public CaptureSlot() {}

        public CaptureSlot(String base64Data, String filename, String size, String extension) {
            this.base64Data = base64Data;
            this.filename = filename;
            this.size = size;
            this.extension = extension;
        }

        public boolean isFilled() {
            return base64Data != null && !base64Data.isEmpty();
        }

        public String getBase64Data() { return base64Data; }
        public void setBase64Data(String base64Data) { this.base64Data = base64Data; }

        public String getFilename() { return filename; }
        public void setFilename(String filename) { this.filename = filename; }

        public String getSize() { return size; }
        public void setSize(String size) { this.size = size; }

        public String getExtension() { return extension; }
        public void setExtension(String extension) { this.extension = extension; }
    }

    // Fingerprints: left/right hand, each with 5 fingers
    private Map<String, CaptureSlot> leftFingerprints;
    private Map<String, CaptureSlot> rightFingerprints;

    // Iris: left and right
    private CaptureSlot leftIris;
    private CaptureSlot rightIris;

    // Face: right, front, left angles
    private CaptureSlot faceRight;
    private CaptureSlot faceFront;
    private CaptureSlot faceLeft;

    public BiometricData() {
        leftFingerprints = new HashMap<>();
        rightFingerprints = new HashMap<>();

        String[] fingers = {"thumb", "index", "middle", "ring", "little"};
        for (String finger : fingers) {
            leftFingerprints.put(finger, new CaptureSlot());
            rightFingerprints.put(finger, new CaptureSlot());
        }

        leftIris = new CaptureSlot();
        rightIris = new CaptureSlot();
        faceRight = new CaptureSlot();
        faceFront = new CaptureSlot();
        faceLeft = new CaptureSlot();
    }

    public int getFilledCount() {
        int count = 0;
        for (CaptureSlot slot : leftFingerprints.values()) {
            if (slot.isFilled()) count++;
        }
        for (CaptureSlot slot : rightFingerprints.values()) {
            if (slot.isFilled()) count++;
        }
        if (leftIris.isFilled()) count++;
        if (rightIris.isFilled()) count++;
        if (faceRight.isFilled()) count++;
        if (faceFront.isFilled()) count++;
        if (faceLeft.isFilled()) count++;
        return count;
    }

    public int getTotalSlots() {
        return 15; // 10 fingers + 2 iris + 3 face
    }

    // --- Getters and Setters ---

    public Map<String, CaptureSlot> getLeftFingerprints() { return leftFingerprints; }
    public void setLeftFingerprints(Map<String, CaptureSlot> leftFingerprints) { this.leftFingerprints = leftFingerprints; }

    public Map<String, CaptureSlot> getRightFingerprints() { return rightFingerprints; }
    public void setRightFingerprints(Map<String, CaptureSlot> rightFingerprints) { this.rightFingerprints = rightFingerprints; }

    public CaptureSlot getLeftIris() { return leftIris; }
    public void setLeftIris(CaptureSlot leftIris) { this.leftIris = leftIris; }

    public CaptureSlot getRightIris() { return rightIris; }
    public void setRightIris(CaptureSlot rightIris) { this.rightIris = rightIris; }

    public CaptureSlot getFaceRight() { return faceRight; }
    public void setFaceRight(CaptureSlot faceRight) { this.faceRight = faceRight; }

    public CaptureSlot getFaceFront() { return faceFront; }
    public void setFaceFront(CaptureSlot faceFront) { this.faceFront = faceFront; }

    public CaptureSlot getFaceLeft() { return faceLeft; }
    public void setFaceLeft(CaptureSlot faceLeft) { this.faceLeft = faceLeft; }
}
