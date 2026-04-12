package com.example.servlet;
import com.example.utils.DBConnection;
import java.io.InputStream;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/AddMovieServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 10,  // 10 MB
    maxFileSize = 1024 * 1024 * 50,        // 50 MB
    maxRequestSize = 1024 * 1024 * 100     // 100 MB
)
public class AddMovieServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        String timePeriod = request.getParameter("time_period");
        String tags = request.getParameter("tagOptions");
        
        // Handle file uploads for thumbnail and trailer
        Part thumbnailPart = request.getPart("thumbnail");
        Part trailerPart = request.getPart("trailer");
        
        InputStream thumbnailInputStream = thumbnailPart.getInputStream();
        InputStream trailerInputStream = trailerPart.getInputStream();
        
        // Handle show times (checkbox values)
        String[] showTimes = request.getParameterValues("timeOptions[]");
        
        try (Connection conn = DBConnection.getConnection()) {
            // Insert movie into movies table with thumbnail and trailer as BLOBs
            String movieQuery = "INSERT INTO movies (movie_name, genre, description, duration, tags, thumbnail, movie_trailer) " +
                                "VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement moviePs = conn.prepareStatement(movieQuery, Statement.RETURN_GENERATED_KEYS);
            moviePs.setString(1, name);
            moviePs.setString(2, category);
            moviePs.setString(3, description);
            moviePs.setString(4, timePeriod);
            moviePs.setString(5, tags);
            moviePs.setBlob(6, thumbnailInputStream);
            moviePs.setBlob(7, trailerInputStream);
            
            int movieRows = moviePs.executeUpdate();
            
            if (movieRows > 0) {
                // Get the generated movie_id
                ResultSet generatedKeys = moviePs.getGeneratedKeys();
                int movieId = -1;
                if (generatedKeys.next()) {
                    movieId = generatedKeys.getInt(1);
                }
                
                // Insert show times into shows table
                if (showTimes != null && movieId != -1) {
                    String showQuery = "INSERT INTO shows (movie_id, show_time) VALUES (?, ?)";
                    PreparedStatement showPs = conn.prepareStatement(showQuery);
                    for (String time : showTimes) {
                        showPs.setInt(1, movieId);
                        showPs.setString(2, time);
                        showPs.addBatch();
                    }
                    showPs.executeBatch();
                }
                
                response.getWriter().println("Movie, trailer, and show times added successfully!");
            } else {
                response.getWriter().println("Failed to add movie.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error while adding movie and show times: " + e.getMessage());
        }
    }
}