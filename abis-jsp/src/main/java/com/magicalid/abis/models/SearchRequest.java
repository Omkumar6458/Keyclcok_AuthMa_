package com.magicalid.abis.models;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

/**
 * Model for Identification and Verification search requests.
 * Holds reference IDs, search scope, and suspect list.
 */
public class SearchRequest implements Serializable {

    private static final long serialVersionUID = 1L;

    private String group;
    private String referenceId;

    // Identification-specific
    private String searchMode;         // "database" or "suspects"
    private List<String> suspectIds;

    // Delete-specific
    private List<String> deleteReferenceIds;

    public SearchRequest() {
        this.group = "default";
        this.searchMode = "database";
        this.suspectIds = new ArrayList<>();
        this.deleteReferenceIds = new ArrayList<>();
    }

    // --- Getters and Setters ---

    public String getGroup() { return group; }
    public void setGroup(String group) { this.group = group; }

    public String getReferenceId() { return referenceId; }
    public void setReferenceId(String referenceId) { this.referenceId = referenceId; }

    public String getSearchMode() { return searchMode; }
    public void setSearchMode(String searchMode) { this.searchMode = searchMode; }

    public List<String> getSuspectIds() { return suspectIds; }
    public void setSuspectIds(List<String> suspectIds) { this.suspectIds = suspectIds; }

    public List<String> getDeleteReferenceIds() { return deleteReferenceIds; }
    public void setDeleteReferenceIds(List<String> deleteReferenceIds) { this.deleteReferenceIds = deleteReferenceIds; }

    public int getSuspectCount() { return suspectIds != null ? suspectIds.size() : 0; }
    public int getDeleteCount() { return deleteReferenceIds != null ? deleteReferenceIds.size() : 0; }
}
