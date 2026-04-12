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

@WebServlet("/ShowsListServlet")
public class ShowsListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String movieId = request.getParameter("movie_id");

        try (Connection conn = DBConnection.getConnection()){

            String query = "SELECT show_id, show_time FROM Shows WHERE movie_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, movieId);
            ResultSet rs = ps.executeQuery();

            JSONArray shows = new JSONArray();
            while (rs.next()) {
                JSONObject show = new JSONObject();
                show.put("show_id", rs.getInt("show_id"));
                show.put("show_time", rs.getString("show_time"));
                shows.put(show);
            }

            response.setContentType("application/json");
            response.getWriter().write(shows.toString());

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error fetching shows.");
        }
    }
}
