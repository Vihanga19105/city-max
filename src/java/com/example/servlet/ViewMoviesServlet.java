package com.example.servlet;

import com.example.utils.DBConnection;
import java.io.IOException;
import java.sql.PreparedStatement;
import java.util.HashMap;
import java.util.ArrayList;
import java.sql.ResultSet;
import java.sql.Connection;
import java.io.PrintWriter;
import com.google.gson.Gson;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ViewMoviesServlet")
public class ViewMoviesServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try (Connection conn = DBConnection.getConnection()) {
            String query = "SELECT * FROM Movies";
            PreparedStatement ps = conn.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            response.setContentType("application/json");
            PrintWriter out = response.getWriter();
            ArrayList<HashMap<String, Object>> movies = new ArrayList<>();

            while (rs.next()) {
                HashMap<String, Object> movie = new HashMap<>();
                movie.put("movie_id", rs.getInt("movie_id"));
                movie.put("movie_name", rs.getString("movie_name"));
                movie.put("genre", rs.getString("genre"));
                movie.put("description", rs.getString("description"));
                movie.put("duration", rs.getString("duration"));
                movie.put("tags", rs.getString("tags"));
                movie.put("thumbnail", rs.getString("thumbnail"));
                movie.put("trailer", rs.getString("trailer"));
                movies.add(movie);
            }

            out.write(new Gson().toJson(movies));
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error while fetching movies.");
        }
    }
}
