package com.voting.servlet;

import com.voting.dao.UserDAO;
import java.io.IOException;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        UserDAO dao = new UserDAO();
        Map<String, Integer> results = dao.getVoteResults();
        int totalVoters = dao.getTotalVoters();
        int votedCount = dao.getVotedCount();
        int notVotedCount = totalVoters - votedCount;

        request.setAttribute("results", results);
        request.setAttribute("totalVoters", totalVoters);
        request.setAttribute("votedCount", votedCount);
        request.setAttribute("notVotedCount", notVotedCount);

        request.getRequestDispatcher("admin.jsp").forward(request, response);
    }
}