package com.voting.servlet;

import com.voting.dao.UserDAO;
import com.voting.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/RegisterServlet")
@MultipartConfig
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String name = request.getParameter("name");
            String userId = request.getParameter("userId");
            String faceDescriptor = 
                request.getParameter("faceDescriptor");

            String fpFeatures = request.getParameter("fingerprintData");

            System.out.println("Name: " + name);
            System.out.println("UserID: " + userId);
            System.out.println("FP Features Length: " + (fpFeatures != null ? fpFeatures.length() : 0));
            System.out.println("Face descriptor: " + 
                (faceDescriptor != null ? "YES" : "NO"));

            if (fpFeatures == null || fpFeatures.isEmpty()) {
                request.setAttribute("error",
                    "Please scan your fingerprint!");
                request.getRequestDispatcher("register.jsp")
                       .forward(request, response);
                return;
            }

            if (faceDescriptor == null || 
                faceDescriptor.isEmpty()) {
                request.setAttribute("error",
                    "Please capture your face!");
                request.getRequestDispatcher("register.jsp")
                       .forward(request, response);
                return;
            }

            User user = new User(userId, name, 
                                fpFeatures, faceDescriptor);
            UserDAO dao = new UserDAO();
            boolean success = dao.registerUser(user);

            System.out.println("Register success: " + success);

            if (success) {
                response.sendRedirect("login.jsp");
            } else {
                request.setAttribute("error", "DB Error: " + UserDAO.lastError);
                request.getRequestDispatcher("register.jsp")
                       .forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error",
                "Error: " + e.getMessage());
            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
        }
    }

}