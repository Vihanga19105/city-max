package com.example.servlet;
import com.example.utils.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import org.json.JSONObject;

@WebServlet("/MovieDetailsServlet")
public class MovieDetailsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        String movieId = request.getParameter("movieId");
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT movie_name, genre, description, duration, thumbnail, " +
                         "DATE_FORMAT(created_at, '%M %d, %Y') AS release_date " +
                         "FROM movies WHERE movie_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, movieId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                JSONObject movie = new JSONObject();
                movie.put("name", rs.getString("movie_name"));
                movie.put("genre", rs.getString("genre"));
                movie.put("description", rs.getString("description"));
                movie.put("duration", rs.getString("duration"));
                
                // Thumbnail URL
                String thumbnailUrl = request.getContextPath() + "/ImageServlet?movie_id=" + movieId;
                movie.put("thumbnail_url", thumbnailUrl);
                
                // Trailer URL
                String trailerUrl = request.getContextPath() + "/VideoServlet?movie_id=" + movieId;
                movie.put("trailer_url", trailerUrl);
                
                movie.put("release_date", rs.getString("release_date"));
                response.getWriter().write(movie.toString());
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Movie not found");
            }
            rs.close();
            pstmt.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error fetching movie details");
        }
    }
}