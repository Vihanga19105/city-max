package com.example.servlet;

import com.google.gson.Gson;

import com.stripe.Stripe;
import com.stripe.exception.StripeException;
import com.stripe.model.checkout.Session;
import com.stripe.param.checkout.SessionCreateParams;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.net.URLEncoder;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Stripe.apiKey = "YOUR_STRIPE_SECRET_KEY_HERE";
        
        // Get parameters from request
        String movie = request.getParameter("movie");
        String show = request.getParameter("show");
        String seats = request.getParameter("seat"); // comma-separated seat IDs
        String userName = request.getParameter("userName");

        if (seats == null || userName == null || show == null || movie == null) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("Missing parameters.");
            return;
        }

        // Split seats string into array and calculate total amount
        String[] seatArray = seats.split(",");
        long pricePerSeat = 1000; // $10.00 in cents
        long totalAmount = pricePerSeat * seatArray.length;

        try {
            // Create success URL with all necessary parameters
            String successUrl = String.format(
                "http://localhost:8080/abc/PaymentSuccessServlet" +
                "?session_id={CHECKOUT_SESSION_ID}" +
                "&seat=%s" +
                "&user_name=%s" +
                "&show=%s" +
                "&movie=%s",
                URLEncoder.encode(seats, "UTF-8"),
                URLEncoder.encode(userName, "UTF-8"),
                URLEncoder.encode(show, "UTF-8"),
                URLEncoder.encode(movie, "UTF-8")
            );

            // Create session with updated amount
            SessionCreateParams params = SessionCreateParams.builder()
                    .setSuccessUrl(successUrl)
                    .setCancelUrl("http://localhost:8080/abc/reservation.jsp")
                    .addLineItem(
                            SessionCreateParams.LineItem.builder()
                                    .setPriceData(SessionCreateParams.LineItem.PriceData.builder()
                                            .setCurrency("usd")
                                            .setUnitAmount(totalAmount)
                                            .setProductData(SessionCreateParams.LineItem.PriceData.ProductData.builder()
                                                    .setName("Movie Reservation - " + seatArray.length + " seats")
                                                    .build())
                                            .build())
                                    .setQuantity(1L)
                                    .build())
                    .setMode(SessionCreateParams.Mode.PAYMENT)
                    .build();

            Session session = Session.create(params);
            Map<String, String> responseData = new HashMap<>();
            responseData.put("sessionId", session.getId());
            response.setContentType("application/json");
            response.getWriter().write(new Gson().toJson(responseData));
        } catch (StripeException e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("Error creating Stripe session: " + e.getMessage());
        }
    }
}
