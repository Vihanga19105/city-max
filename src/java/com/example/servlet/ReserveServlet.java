package com.example.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ReserveServlet")
public class ReserveServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String movieId = request.getParameter("movie");
        String showId = request.getParameter("show");
        String seatNumber = request.getParameter("seat");
        String userName = request.getParameter("userName");

        try {
            // Database connection
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/abc_cinema", "root", "password");

            // Reserve the seat
            String query = "INSERT INTO Reservations (seat_id, user_name) " +
                           "SELECT seat_id, ? FROM Seats " +
                           "WHERE show_id = ? AND seat_number = ? AND status = 'Available'";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, userName);
            ps.setString(2, showId);
            ps.setString(3, seatNumber);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                // Mark seat as reserved
                String updateQuery = "UPDATE Seats SET status = 'Booked' " +
                                     "WHERE show_id = ? AND seat_number = ?";
                PreparedStatement updatePs = conn.prepareStatement(updateQuery);
                updatePs.setString(1, showId);
                updatePs.setString(2, seatNumber);
                updatePs.executeUpdate();

                response.getWriter().println("Reservation successful!");
            } else {
                response.getWriter().println("Seat is already booked!");
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error during reservation!");
        }
    }
}
