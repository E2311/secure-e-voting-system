package com.voting.dao;

import com.voting.model.User;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.LinkedHashMap;

public class UserDAO {
    public static String lastError = "";


    public boolean registerUser(User user) {
        String sql = "INSERT INTO users " +
                    "(college_id, name, fingerprint_features, " +
                    "face_descriptor, voted) " +
                    "VALUES (?, ?, ?, ?, false)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getUserId());
            ps.setString(2, user.getName());
            ps.setString(3, user.getFingerprintFeatures());
            ps.setString(4, user.getFaceDescriptor());
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            lastError = e.getMessage();
            return false;
        }
    }

    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM users";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                User u = new User();
                u.setId(rs.getInt("user_id")); // old SQL uses user_id as PK INT
                u.setUserId(rs.getString("college_id"));
                u.setName(rs.getString("name"));
                u.setFingerprintFeatures(
                    rs.getString("fingerprint_features"));
                u.setFaceDescriptor(
                    rs.getString("face_descriptor"));
                u.setHasVoted(rs.getBoolean("voted"));
                users.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return users;
    }

    public User getUserByCollegeId(String collegeId) {
        String sql = "SELECT * FROM users WHERE college_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, collegeId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User u = new User();
                    u.setId(rs.getInt("user_id"));
                    u.setUserId(rs.getString("college_id"));
                    u.setName(rs.getString("name"));
                    u.setFingerprintFeatures(rs.getString("fingerprint_features"));
                    u.setFaceDescriptor(rs.getString("face_descriptor"));
                    u.setHasVoted(rs.getBoolean("voted"));
                    return u;
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    public boolean saveVote(String userId, String candidate) {
        String sqlSearch = "SELECT user_id FROM users WHERE college_id = ?";
        String sqlInsert = "INSERT INTO votes (user_id, candidate) VALUES (?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement psSearch = conn.prepareStatement(sqlSearch)) {
            
            psSearch.setString(1, userId);
            try (ResultSet rs = psSearch.executeQuery()) {
                if (rs.next()) {
                    int internalId = rs.getInt("user_id");
                    try (PreparedStatement psInsert = conn.prepareStatement(sqlInsert)) {
                        psInsert.setInt(1, internalId);
                        psInsert.setString(2, candidate);
                        psInsert.executeUpdate();
                        return true;
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            lastError = e.getMessage();
        }
        return false;
    }

    public boolean updateVotedStatus(String userId) {
        String sql = "UPDATE users SET voted = true " +
                    "WHERE college_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public Map<String, Integer> getVoteResults() {
        Map<String, Integer> results = new LinkedHashMap<>();
        String sql = "SELECT candidate, COUNT(*) as count " +
                    "FROM votes GROUP BY candidate";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                results.put(rs.getString("candidate"),
                           rs.getInt("count"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return results;
    }

    public int getTotalVoters() {
        String sql = "SELECT COUNT(*) FROM users";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getVotedCount() {
        String sql = "SELECT COUNT(*) FROM users " +
                    "WHERE voted = true";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
}
