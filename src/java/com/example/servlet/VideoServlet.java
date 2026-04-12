package com.example.servlet;
import com.example.utils.DBConnection;
import java.io.IOException;
import java.io.OutputStream;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/VideoServlet")
public class VideoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String movieId = request.getParameter("movie_id");
        
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT movie_trailer FROM movies WHERE movie_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, movieId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Blob blob = rs.getBlob("movie_trailer");
                if (blob != null) {
                    // Set content type to video
                    response.setContentType("video/mp4");
                    
                    // Get output stream
                    try (OutputStream out = response.getOutputStream();
                         java.io.InputStream in = blob.getBinaryStream()) {
                        
                        byte[] buffer = new byte[4096];
                        int length;
                        while ((length = in.read(buffer)) > 0) {
                            out.write(buffer, 0, length);
                        }
                    }
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "No trailer found");
                }
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Movie not found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error retrieving trailer");
        }
    }
}