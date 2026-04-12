package com.example.servlet;

import com.example.utils.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.InputStream;

@WebServlet("/EditMovieServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 10,  // 10 MB
    maxFileSize = 1024 * 1024 * 50,        // 50 MB
    maxRequestSize = 1024 * 1024 * 100     // 100 MB
)
public class EditMovieServlet extends HttpServlet {
    
    // Handle GET request to show the edit form
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int movieId = Integer.parseInt(request.getParameter("movie_id"));

        try {
            Connection conn = DBConnection.getConnection();
            String query = "SELECT * FROM Movies WHERE movie_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, movieId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // Generate the form HTML with embedded script for handling file preview
                StringBuilder formHtml = new StringBuilder();
                formHtml.append("<form id='editMovieForm' enctype='multipart/form-data' class='container mt-4'>")
                    .append("<input type='hidden' name='movie_id' value='" + movieId + "'>")
                    .append("<div class='row'>")
                    .append("  <div class='col-md-6'>")
                    // Thumbnail section
                    .append("    <div class='mb-3'>")
                    .append("      <label for='thumbnail' class='form-label'>Current Thumbnail:</label>")
                    .append("      <img id='current-thumbnail' src='./ImageServlet?movie_id=" + movieId + "' class='img-fluid mb-2' style='max-height: 200px;'>")
                    .append("      <input type='file' class='form-control' name='thumbnail' id='thumbnail' accept='image/*'>")
                    .append("      <img id='thumbnail-preview' src='' class='img-fluid mt-2' style='display:none; max-height: 200px;'>")
                    .append("    </div>")
                    
                    // Trailer section
                    .append("    <div class='mb-3'>")
                    .append("      <label for='trailer_video' class='form-label'>Current Trailer:</label>")
                    .append("      <video id='current-trailer' controls class='img-fluid mb-2' style='max-height: 200px;'>")
                    .append("        <source src='./VideoServlet?movie_id=" + movieId + "' type='video/mp4'>")
                    .append("        Your browser does not support the video tag.")
                    .append("      </video>")
                    .append("      <input type='file' class='form-control' name='trailer_video' id='trailer_video' accept='video/*'>")
                    .append("      <video id='trailer-preview' controls class='img-fluid mt-2' style='display:none; max-height: 200px;'></video>")
                    .append("    </div>")
                    .append("  </div>")
                    
                    .append("  <div class='col-md-6'>")
                    // Existing movie details fields
                    .append("    <div class='mb-3'>")
                    .append("      <label for='movie_name' class='form-label'>Movie Name:</label>")
                    .append("      <input type='text' class='form-control' name='movie_name' value='" + rs.getString("movie_name") + "' id='movie_name'>")
                    .append("    </div>")

                    .append("    <div class='mb-3'>")
                    .append("      <label for='genre' class='form-label'>Genre:</label>")
                    .append("      <input type='text' class='form-control' name='genre' value='" + rs.getString("genre") + "' id='genre'>")
                    .append("    </div>")

                    .append("    <div class='mb-3'>")
                    .append("      <label for='description' class='form-label'>Description:</label>")
                    .append("      <textarea class='form-control' name='description' id='description'>" + rs.getString("description") + "</textarea>")
                    .append("    </div>")

                    .append("    <div class='mb-3'>")
                    .append("      <label for='duration' class='form-label'>Duration:</label>")
                    .append("      <input type='text' class='form-control' name='duration' value='" + rs.getString("duration") + "' id='duration'>")
                    .append("    </div>")

                    .append("    <div class='mb-3'>")
                    .append("      <label for='tags' class='form-label'>Tags:</label>")
                    .append("      <select class='form-control' name='tags' id='tags'>")
                    .append("        <option value=''>Select an option</option>")
                    .append("        <option value='TrendingNow' " + (rs.getString("tags").equals("TrendingNow") ? "selected" : "") + ">Trending Now</option>")
                    .append("        <option value='Upcoming' " + (rs.getString("tags").equals("Upcoming") ? "selected" : "") + ">Upcoming</option>")
                    .append("        <option value='NowShowing' " + (rs.getString("tags").equals("NowShowing") ? "selected" : "") + ">Now Showing</option>")
                    .append("      </select>")
                    .append("    </div>")

                    .append("    <div class='mb-3 text-center'>")
                    .append("      <button id='updateMovie' type='button' class='btn btn-primary' onclick='saveMovieDetails()'>Update</button>")
                    .append("    </div>")
                    .append("  </div>")
                    .append("</div>")
                    .append("</form>")
                    
                    // Add JavaScript for file preview
                    .append("<script>")
                    .append("$(document).ready(function() {")
                    // Thumbnail preview
                    .append("  $('#thumbnail').on('change', function(event) {")
                    .append("    var file = event.target.files[0];")
                    .append("    var reader = new FileReader();")
                    .append("    reader.onload = function(e) {")
                    .append("      $('#thumbnail-preview').attr('src', e.target.result).show();")
                    .append("    };")
                    .append("    reader.readAsDataURL(file);")
                    .append("  });")
                    
                    // Trailer preview
                    .append("  $('#trailer_video').on('change', function(event) {")
                    .append("    var file = event.target.files[0];")
                    .append("    var reader = new FileReader();")
                    .append("    reader.onload = function(e) {")
                    .append("      $('#trailer-preview').attr('src', e.target.result).show();")
                    .append("    };")
                    .append("    reader.readAsDataURL(file);")
                    .append("  });")
                    .append("});")
                    .append("</script>");

                response.setContentType("text/html");
                response.getWriter().write(formHtml.toString());
            } else {
                response.getWriter().println("Movie not found");
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error fetching movie data");
        }
    }

    // Handle POST request to update the movie in the database
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        int movieId = Integer.parseInt(request.getParameter("movie_id"));
        String movie_name = request.getParameter("movie_name");
        String genre = request.getParameter("genre");
        String description = request.getParameter("description");
        String duration = request.getParameter("duration");
        String tags = request.getParameter("tags");

        try {
            Connection conn = DBConnection.getConnection();
            
            // Handle thumbnail upload
            Part thumbnailPart = request.getPart("thumbnail");
            InputStream thumbnailInputStream = null;
            if (thumbnailPart != null && thumbnailPart.getSize() > 0) {
                thumbnailInputStream = thumbnailPart.getInputStream();
            }

            // Handle trailer video upload
            Part trailerPart = request.getPart("trailer_video");
            InputStream trailerInputStream = null;
            if (trailerPart != null && trailerPart.getSize() > 0) {
                trailerInputStream = trailerPart.getInputStream();
            }

            // Prepare update query based on whether files are uploaded
            String query;
            PreparedStatement ps;
            if (thumbnailInputStream != null && trailerInputStream != null) {
                // Update with both thumbnail and trailer
                query = "UPDATE Movies SET movie_name = ?, genre = ?, description = ?, duration = ?, tags = ?, thumbnail = ?, movie_trailer = ? WHERE movie_id = ?";
                ps = conn.prepareStatement(query);
                ps.setString(1, movie_name);
                ps.setString(2, genre);
                ps.setString(3, description);
                ps.setString(4, duration);
                ps.setString(5, tags);
                ps.setBlob(6, thumbnailInputStream);
                ps.setBlob(7, trailerInputStream);
                ps.setInt(8, movieId);
            } else if (thumbnailInputStream != null) {
                // Update only thumbnail
                query = "UPDATE Movies SET movie_name = ?, genre = ?, description = ?, duration = ?, tags = ?, thumbnail = ? WHERE movie_id = ?";
                ps = conn.prepareStatement(query);
                ps.setString(1, movie_name);
                ps.setString(2, genre);
                ps.setString(3, description);
                ps.setString(4, duration);
                ps.setString(5, tags);
                ps.setBlob(6, thumbnailInputStream);
                ps.setInt(7, movieId);
            } else if (trailerInputStream != null) {
                // Update only trailer
                query = "UPDATE Movies SET movie_name = ?, genre = ?, description = ?, duration = ?, tags = ?, movie_trailer = ? WHERE movie_id = ?";
                ps = conn.prepareStatement(query);
                ps.setString(1, movie_name);
                ps.setString(2, genre);
                ps.setString(3, description);
                ps.setString(4, duration);
                ps.setString(5, tags);
                ps.setBlob(6, trailerInputStream);
                ps.setInt(7, movieId);
            } else {
                // Update only text fields
                query = "UPDATE Movies SET movie_name = ?, genre = ?, description = ?, duration = ?, tags = ? WHERE movie_id = ?";
                ps = conn.prepareStatement(query);
                ps.setString(1, movie_name);
                ps.setString(2, genre);
                ps.setString(3, description);
                ps.setString(4, duration);
                ps.setString(5, tags);
                ps.setInt(6, movieId);
            }

            // Execute update query
            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.setContentType("text/plain");
                response.getWriter().println("Movie updated successfully!");
            } else {
                response.setContentType("text/plain");
                response.getWriter().println("Failed to update movie.");
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/plain");
            response.getWriter().println("Error updating movie: " + e.getMessage());
        }
    }
}