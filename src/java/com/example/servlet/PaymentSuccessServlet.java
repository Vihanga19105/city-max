package com.example.servlet;

import com.example.utils.DBConnection;
import com.example.utils.EmailUtils;
import com.stripe.Stripe;
import com.stripe.exception.StripeException;
import com.stripe.model.checkout.Session;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;



@WebServlet("/PaymentSuccessServlet")
public class PaymentSuccessServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String sessionId = request.getParameter("session_id");
        String seats = request.getParameter("seat");
        String userName = request.getParameter("user_name");
        String show = request.getParameter("show");
        String movie = request.getParameter("movie");
        
        String userEmail = (String) request.getSession().getAttribute("email");

        System.out.println("Received parameters:");
        System.out.println("sessionId: " + sessionId);
        System.out.println("seats: " + seats);
        System.out.println("userName: " + userName);
        System.out.println("show: " + show);
        System.out.println("movie: " + movie);

        if (sessionId == null || seats == null || userName == null || show == null || movie == null) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("Missing parameters. Required: session_id, seat, user_name, show, movie");
            return;
        }

        String[] seatArray = seats.split(",");

        Stripe.apiKey = "YOUR_STRIPE_SECRET_KEY_HERE";

        try {
            Session session = Session.retrieve(sessionId);
            if ("complete".equals(session.getStatus())) { 
                Connection conn = null;
                try {
                    conn = DBConnection.getConnection();
                    conn.setAutoCommit(false);

                    for (String seat : seatArray) {
                        String insertReservation = "INSERT INTO reservations (seat_id, user_name) VALUES (?, ?)";
                        try (PreparedStatement ps1 = conn.prepareStatement(insertReservation)) {
                            ps1.setString(1, seat.trim());
                            ps1.setString(2, userName);
                            ps1.executeUpdate();
                        }

                        String updateSeatStatus = "UPDATE Seats SET status = 'Booked' WHERE seat_id = ?";
                        try (PreparedStatement ps2 = conn.prepareStatement(updateSeatStatus)) {
                            ps2.setString(1, seat.trim());
                            ps2.executeUpdate();
                        }
                    }

                    conn.commit();
                    
                    // Send confirmation email
                    if (userEmail != null && !userEmail.isEmpty()) {
                        String emailSubject = "Your Movie Reservation Confirmation";
                        String emailBody = String.format(
                            "Dear %s,\n\n" +
                            "Thank you for your reservation!\n\n" +
                            "Here are your reservation details:\n" +
                            "Movie: %s\n" +
                            "Show: %s\n" +
                            "Seats: %s\n\n" +
                            "Enjoy your movie!\n\n" +
                            "Best regards,\nCityMax Movies",
                            userName, movie, show, seats
                        );

                        EmailUtils.sendEmail(userEmail, emailSubject, emailBody);
                    }

                    response.sendRedirect("SuccessPage.jsp");
                } catch (SQLException e) {
                    if (conn != null) {
                        try {
                            conn.rollback();
                        } catch (SQLException ex) {
                            ex.printStackTrace();
                        }
                    }
                    e.printStackTrace();
                    response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                    response.getWriter().write("Database error: " + e.getMessage());
                } finally {
                    if (conn != null) {
                        try {
                            conn.close();
                        } catch (SQLException e) {
                            e.printStackTrace();
                        }
                    }
                }
            } else {
                response.sendRedirect("reservation.jsp?error=PaymentIncomplete");
            }
        } catch (StripeException e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("Error verifying payment: " + e.getMessage());
        }
    }
}