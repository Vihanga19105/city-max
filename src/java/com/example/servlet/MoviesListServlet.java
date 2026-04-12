package com.example.servlet;

import com.example.utils.DBConnection;
import com.google.gson.Gson;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/MoviesListServlet")
public class MoviesListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ArrayList<HashMap<String, String>> movieList = new ArrayList<>();
        
        try {
            Connection conn = DBConnection.getConnection();
            String query = "SELECT * FROM Movies";
            PreparedStatement ps = conn.prepareStatement(query);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                HashMap<String, String> movie = new HashMap<>();
                movie.put("movie_id", String.valueOf(rs.getInt("movie_id")));
                movie.put("movie_name", rs.getString("movie_name"));
                movie.put("genre", rs.getString("genre"));
                movie.put("description", rs.getString("description"));
                movie.put("duration", rs.getString("duration"));
                movie.put("tags", rs.getString("tags"));
                movie.put("movie_trailer", rs.getString("movie_trailer"));
                
                movieList.add(movie);
            }
            
            // Convert list to JSON
            String jsonResponse = new Gson().toJson(movieList);
            response.setContentType("application/json");
            response.getWriter().write(jsonResponse);
            
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"error\":\"Error fetching movie data\"}");
        }
    }
}
