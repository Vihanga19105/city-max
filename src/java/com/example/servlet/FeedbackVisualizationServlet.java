package com.example.servlet;

import com.example.utils.DBConnection;
import com.google.gson.Gson;
import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/FeedbackVisualizationServlet")
public class FeedbackVisualizationServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ArrayList<HashMap<String, Object>> feedbackData = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {
            // Updated query to fetch customer_name and feedback_text
            String query = "SELECT customer_name, feedback_text, rating, COUNT(*) AS count " +
                           "FROM Feedbacks GROUP BY customer_name, feedback_text, rating";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(query);

            while (rs.next()) {
                HashMap<String, Object> map = new HashMap<>();
                map.put("customer_name", rs.getString("customer_name"));
                map.put("feedback_text", rs.getString("feedback_text"));
                map.put("rating", rs.getInt("rating"));
                map.put("count", rs.getInt("count"));
                feedbackData.add(map);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Convert feedback data to JSON
        String json = new Gson().toJson(feedbackData);
        response.setContentType("application/json");
        response.getWriter().write(json);
    }
}
