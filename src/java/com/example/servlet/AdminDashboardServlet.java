package com.example.servlet;

import com.example.utils.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.json.JSONObject;

@WebServlet("/AdminDashboardServlet")
public class AdminDashboardServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        JSONObject jsonResponse = new JSONObject();

        try (Connection conn = DBConnection.getConnection()) {
            // Debugging log
            System.out.println("AdminDashboardServlet called");

            // Query for total movies
            String movieQuery = "SELECT COUNT(*) AS totalMovies FROM movies";
            try (PreparedStatement pstMovie = conn.prepareStatement(movieQuery);
                 ResultSet rsMovie = pstMovie.executeQuery()) {
                if (rsMovie.next()) {
                    jsonResponse.put("totalMovies", rsMovie.getInt("totalMovies"));
                }
            }

            // Query for total feedback
            String feedbackQuery = "SELECT COUNT(*) AS totalFeedback FROM feedbacks";
            try (PreparedStatement pstFeedback = conn.prepareStatement(feedbackQuery);
                 ResultSet rsFeedback = pstFeedback.executeQuery()) {
                if (rsFeedback.next()) {
                    jsonResponse.put("totalFeedback", rsFeedback.getInt("totalFeedback"));
                }
            }
            
            String availableSeatsQuery = "SELECT COUNT(*) AS availableSeats FROM Seats WHERE status = 'Available'";
            try (PreparedStatement pstSeats = conn.prepareStatement(availableSeatsQuery);
                 ResultSet rsSeats = pstSeats.executeQuery()) {
                if (rsSeats.next()) {
                    jsonResponse.put("availableSeats", rsSeats.getInt("availableSeats"));
                }
            }
            
            String bookedSeatsQuery = "SELECT COUNT(*) AS bookedSeats FROM Seats WHERE status = 'Booked'";
            try (PreparedStatement pstBooked = conn.prepareStatement(bookedSeatsQuery);
                 ResultSet rsBooked = pstBooked.executeQuery()) {
                if (rsBooked.next()) {
                    jsonResponse.put("bookedSeats", rsBooked.getInt("bookedSeats"));
                }
            }

            // Debugging log
            System.out.println("JSON Response: " + jsonResponse.toString());

            // Send response
            response.getWriter().write(jsonResponse.toString());
        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.put("error", e.getMessage());
            response.getWriter().write(jsonResponse.toString());
        }
    }
}

