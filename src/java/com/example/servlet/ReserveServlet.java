package com.example.servlet;

import com.google.gson.Gson;

import java.io.BufferedReader;
import java.util.List;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/ReserveServlet")
public class ReserveServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        BufferedReader reader = request.getReader();
        Gson gson = new Gson();
        ReservationRequest reservationRequest = gson.fromJson(reader, ReservationRequest.class);

        if (reservationRequest == null || reservationRequest.getReservations() == null 
            || reservationRequest.getReservations().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("Invalid reservation data");
            return;
        }

        response.setContentType("application/json");
        response.getWriter().write(gson.toJson(reservationRequest));
    }

    // Inner classes to structure reservation data
    static class ReservationRequest {
        List<Reservation> reservations;
        public List<Reservation> getReservations() { return reservations; }
    }

    static class Reservation {
        String movie;
        String show;
        String seat;
        String userName;
    }
}
