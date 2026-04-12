package com.example.servlet;

import com.example.utils.DBConnection;

import com.stripe.model.Event;
import com.stripe.net.ApiResource;
import com.stripe.model.checkout.Session;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/StripeWebhookServlet")
public class StripeWebhookServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String payload = request.getReader().lines().reduce("", String::concat);

        try {
            Event event = ApiResource.GSON.fromJson(payload, Event.class);

            if ("checkout.session.completed".equals(event.getType())) {
                Session session = (Session) event.getDataObjectDeserializer().getObject().orElse(null);
                if (session != null) {
                    String seat = session.getMetadata().get("seat");
                    try (Connection conn = DBConnection.getConnection()) {
                        String sql = "UPDATE Seats SET status = 'Booked' WHERE seat_id = ?";
                        PreparedStatement ps = conn.prepareStatement(sql);
                        ps.setString(1, seat);
                        ps.executeUpdate();
                    }
                }
            }
            response.setStatus(HttpServletResponse.SC_OK);
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
        }
    }
}
