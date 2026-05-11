package com.voting.servlet;

import com.voting.dao.UserDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/VoteServlet")
public class VoteServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String userId = (String) session.getAttribute("userId");
        String candidate = request.getParameter("candidate");

        if (candidate == null || candidate.isEmpty()) {
            request.setAttribute("error", "Please select a candidate!");
            request.getRequestDispatcher("voting.jsp").forward(request, response);
            return;
        }

        UserDAO dao = new UserDAO();
        boolean voteSaved = dao.saveVote(userId, candidate);
        boolean statusUpdated = dao.updateVotedStatus(userId);

        if (voteSaved && statusUpdated) {
            session.invalidate();
            response.sendRedirect("success.jsp");
        } else {
            request.setAttribute("error", "Vote failed! Try again.");
            request.getRequestDispatcher("voting.jsp").forward(request, response);
        }
    }
}