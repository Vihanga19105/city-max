package com.example.servlet;

import com.example.utils.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/FeedbackServlet")
public class FeedbackServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String customerName = request.getParameter("customerName");
        String feedbackText = request.getParameter("feedbackText");
        String rating = request.getParameter("rating");

        response.setContentType("application/json");

        try (Connection conn = DBConnection.getConnection()) {
            String query = "INSERT INTO Feedbacks (customer_name, feedback_text, rating) VALUES (?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, customerName);
            ps.setString(2, feedbackText);
            ps.setInt(3, Integer.parseInt(rating));

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.getWriter().write("{\"status\":\"success\", \"message\":\"Feedback submitted successfully!\"}");
            } else {
                response.getWriter().write("{\"status\":\"fail\", \"message\":\"Failed to submit feedback!\"}");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"status\":\"error\", \"message\":\"Error submitting feedback!\"}");
        }
    }
}

