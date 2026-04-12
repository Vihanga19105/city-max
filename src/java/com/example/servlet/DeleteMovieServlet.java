package com.example.servlet;

import com.example.utils.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteMovieServlet")
public class DeleteMovieServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int movieId = Integer.parseInt(request.getParameter("movie_id"));
        
        try (Connection conn = DBConnection.getConnection()) {
            // Start a transaction to ensure both deletions happen atomically
            conn.setAutoCommit(false);

            // Delete from Shows table where movie_id matches
            String deleteShowsQuery = "DELETE FROM Shows WHERE movie_id = ?";
            try (PreparedStatement psShows = conn.prepareStatement(deleteShowsQuery)) {
                psShows.setInt(1, movieId);
                psShows.executeUpdate();
            }

            // Delete from Movies table
            String deleteMovieQuery = "DELETE FROM Movies WHERE movie_id = ?";
            try (PreparedStatement psMovie = conn.prepareStatement(deleteMovieQuery)) {
                psMovie.setInt(1, movieId);
                int rows = psMovie.executeUpdate();
                
                // Commit transaction if both deletions are successful
                if (rows > 0) {
                    conn.commit();
                    response.getWriter().println("Movie and relevant showtimes deleted successfully!");
                } else {
                    conn.rollback();
                    response.getWriter().println("Failed to delete movie.");
                }
            } catch (Exception e) {
                conn.rollback();
                e.printStackTrace();
                response.getWriter().println("Error while deleting movie.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error while deleting movie and showtimes.");
        }
    }
}