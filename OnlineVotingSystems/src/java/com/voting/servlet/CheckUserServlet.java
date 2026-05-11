package com.voting.servlet;

import com.voting.dao.UserDAO;
import com.voting.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CheckUserServlet")
public class CheckUserServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");
        
        String userId = request.getParameter("userId");
        if (userId != null && !userId.trim().isEmpty()) {
            UserDAO dao = new UserDAO();
            User exists = dao.getUserByCollegeId(userId.trim());
            try (PrintWriter out = response.getWriter()) {
                if (exists != null) {
                    out.print("EXISTS");
                } else {
                    out.print("AVAILABLE");
                }
            }
        }
    }
}
