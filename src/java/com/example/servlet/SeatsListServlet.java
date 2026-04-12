package com.example.servlet;

import com.example.utils.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import org.json.JSONArray;
import org.json.JSONObject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SeatsListServlet")
public class SeatsListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String showId = request.getParameter("show_id");

        try (Connection conn = DBConnection.getConnection()) {
            String query = "SELECT seat_id, seat_number, status FROM Seats WHERE show_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, showId);
            ResultSet rs = ps.executeQuery();

            // Create a JSON array to hold seat data
            JSONArray seats = new JSONArray();
            while (rs.next()) {
                JSONObject seat = new JSONObject();
                seat.put("seat_id", rs.getString("seat_id")); 
                seat.put("seat_number", rs.getString("seat_number"));
                seat.put("is_available", "Available".equals(rs.getString("status")));
                seats.put(seat);
            }

            // Set response type and send JSON response
            response.setContentType("application/json");
            response.getWriter().write(seats.toString());
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().println("Error fetching seats.");
        }
    }
}
