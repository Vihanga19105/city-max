package com.example.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import com.example.utils.DBConnection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.json.JSONArray;
import org.json.JSONObject;

@WebServlet("/SeatServlet")
public class SeatServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String showId = request.getParameter("show_id");

        try (Connection conn = DBConnection.getConnection()) {

            String query = "SELECT seat_number, status FROM seats WHERE show_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, showId);
            ResultSet rs = ps.executeQuery();

            JSONArray seatsArray = new JSONArray();

            while (rs.next()) {
                JSONObject seat = new JSONObject();
                seat.put("seat_number", rs.getInt("seat_number"));
                seat.put("status", rs.getString("status"));
                seatsArray.put(seat);
            }

            response.setContentType("application/json");
            response.getWriter().write(seatsArray.toString());
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
