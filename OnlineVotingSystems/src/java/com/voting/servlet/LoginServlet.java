package com.voting.servlet;

import com.voting.dao.UserDAO;
import com.voting.model.User;
import com.voting.biometric.FeatureMatcher;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet("/LoginServlet")
@MultipartConfig
public class LoginServlet extends HttpServlet {

    private static final double FACE_THRESHOLD = 0.48;

    @Override
    protected void doPost(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String userId = request.getParameter("userId");
            String inputFP = request.getParameter("fingerprintData");
            String inputFaceDescriptor =
                request.getParameter("faceDescriptor");

            System.out.println("ID: " + userId);
            System.out.println("Face: " +
                (inputFaceDescriptor != null ? "YES" : "NO"));

            if (userId == null || userId.trim().isEmpty()) {
                request.setAttribute("error", "Please enter Voter ID!");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            if (inputFP == null || inputFP.trim().isEmpty()) {
                request.setAttribute("error",
                    "Please scan fingerprint!");
                request.getRequestDispatcher("login.jsp")
                       .forward(request, response);
                return;
            }

            if (inputFaceDescriptor == null ||
                inputFaceDescriptor.isEmpty()) {
                request.setAttribute("error",
                    "Please capture your face!");
                request.getRequestDispatcher("login.jsp")
                       .forward(request, response);
                return;
            }

            double[] inputDesc = parseDescriptor(
                inputFaceDescriptor);

            UserDAO dao = new UserDAO();
            User matchedUser = dao.getUserByCollegeId(userId);

            if (matchedUser != null) {
                // 1. Face Match
                // Threshold 0.55 is the standard face-api.js threshold for matching the same person in varying lights
                double[] storedFaceDesc = parseDescriptor(matchedUser.getFaceDescriptor());
                double faceDist = euclideanDistance(storedFaceDesc, inputDesc);
                boolean faceMatch = faceDist < 0.48;
                
                // 2. Fingerprint Match (Dice Coefficient Logic)
                boolean fpMatch = FeatureMatcher.match(matchedUser.getFingerprintFeatures(), inputFP);

                System.out.println("DEBUG - Face Match: " + faceMatch + " (Dist: " + faceDist + ")");
                System.out.println("DEBUG - FP Match: " + fpMatch);

                // Generic fallback error message as requested
                if (!faceMatch || !fpMatch) {
                    request.setAttribute("error", "Authentication Failed!");
                    matchedUser = null;
                }
            } else {
                request.setAttribute("error", "Voter ID not found!");
            }

            if (matchedUser == null) {
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            if (matchedUser.isHasVoted()) {
                request.setAttribute("error",
                    "You have already voted!");
                request.getRequestDispatcher("login.jsp")
                       .forward(request, response);
                return;
            }

            HttpSession session = request.getSession();
            session.setAttribute("userName", matchedUser.getName());
            session.setAttribute("userId", matchedUser.getUserId());
            response.sendRedirect("voting.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("LOGIN ERROR: " + e.getMessage());
            request.setAttribute("error",
                "Error: " + e.getMessage());
            request.getRequestDispatcher("login.jsp")
                   .forward(request, response);
        }
    }

    private double[] parseDescriptor(String json) {
        json = json.replace("[","").replace("]","");
        String[] parts = json.split(",");
        double[] desc = new double[parts.length];
        for (int i = 0; i < parts.length; i++) {
            desc[i] = Double.parseDouble(parts[i].trim());
        }
        return desc;
    }

    private double euclideanDistance(double[] a, double[] b) {
        double sum = 0;
        int len = Math.min(a.length, b.length);
        for (int i = 0; i < len; i++) {
            sum += Math.pow(a[i] - b[i], 2);
        }
        return Math.sqrt(sum);
    }

    private String bytesToFeatures(byte[] bytes) {
        StringBuilder features = new StringBuilder();
        for (int i = 0; i < bytes.length; i += 100) {
            features.append(bytes[i] & 0xFF).append(",");
        }
        return features.toString();
    }
}