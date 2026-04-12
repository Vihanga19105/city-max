package com.example.servlet;

import com.example.utils.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import org.json.JSONArray;
import org.json.JSONObject;

@WebServlet("/MoviesServlet")
public class MoviesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        String category = request.getParameter("category");
        if (category == null || category.isEmpty()) {
            category = "nowShowing"; // Default category
        }

        try (Connection conn = DBConnection.getConnection()) {
            // SQL query to fetch movies based on the category
            String sql = "SELECT movie_id, movie_name, genre, duration, thumbnail FROM movies WHERE tags = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, category);

            ResultSet rs = pstmt.executeQuery();

            JSONArray moviesArray = new JSONArray();

            // Build the JSON array with movie details
            while (rs.next()) {
                JSONObject movie = new JSONObject();
                movie.put("movie_id", rs.getString("movie_id"));
                movie.put("thumbnail_url", request.getContextPath() + "/ImageServlet?movie_id=" + rs.getString("movie_id"));
                movie.put("name", rs.getString("movie_name"));
                movie.put("genre", rs.getString("genre"));
                movie.put("duration", rs.getString("duration"));
                moviesArray.put(movie);
            }

            // Send the JSON response
            response.getWriter().write(moviesArray.toString());

            rs.close();
            pstmt.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
            "Error fetching movie details");
        }
    }
}
