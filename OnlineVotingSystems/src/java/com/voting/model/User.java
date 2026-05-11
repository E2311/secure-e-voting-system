package com.voting.model;

public class User {
    private int id;
    private String userId;
    private String name;
    private String fingerprintFeatures;
    private String faceDescriptor;
    private boolean hasVoted;

    public User() {}

    public User(String userId, String name,
                String fingerprintFeatures,
                String faceDescriptor) {
        this.userId = userId;
        this.name = name;
        this.fingerprintFeatures = fingerprintFeatures;
        this.faceDescriptor = faceDescriptor;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getFingerprintFeatures() { return fingerprintFeatures; }
    public void setFingerprintFeatures(String fingerprintFeatures) {
        this.fingerprintFeatures = fingerprintFeatures;
    }

    public String getFaceDescriptor() { return faceDescriptor; }
    public void setFaceDescriptor(String faceDescriptor) {
        this.faceDescriptor = faceDescriptor;
    }

    public boolean isHasVoted() { return hasVoted; }
    public void setHasVoted(boolean hasVoted) { this.hasVoted = hasVoted; }
}