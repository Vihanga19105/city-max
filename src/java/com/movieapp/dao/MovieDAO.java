package com.movieapp.dao;

import com.movieapp.model.Movie;
import com.example.utils.DBConnection;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;



public class MovieDAO {
    private Connection connection;


    public MovieDAO() {
        try {
            this.connection = DBConnection.getConnection();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public boolean createMovie(Movie movie) {
        String sql = "INSERT INTO movies " +
                "(movie_name, genre, duration, description, " +
                "tags, thumbnail, movie_trailer) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setString(1, movie.getMovieName());
            pstmt.setString(2, movie.getGenre());
            pstmt.setString(3, movie.getDuration());
            pstmt.setString(4, movie.getDescription());
            pstmt.setString(5, movie.getTags());
            pstmt.setString(6, movie.getThumbnail());
            pstmt.setString(7, movie.getMovieTrailer());

            int affectedRows = pstmt.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet generatedKeys = pstmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        movie.setMovieId(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }


    public List<Movie> getAllMovies() {
        List<Movie> movies = new ArrayList<>();
        String sql = "SELECT * FROM movies ORDER BY created_at DESC";

        try (Statement stmt = connection.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Movie movie = mapResultSetToMovie(rs);
                movies.add(movie);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return movies;
    }


    public Movie getMovieById(int movieId) {
        String sql = "SELECT * FROM movies WHERE movie_id = ?";

        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, movieId);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToMovie(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public boolean updateMovie(Movie movie) {
        String sql = "UPDATE movies SET " +
                "movie_name=?, genre=?, duration=?, description=?, " +
                "tags=?, thumbnail=?, movie_trailer=? " +
                "WHERE movie_id=?";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setString(1, movie.getMovieName());
            pstmt.setString(2, movie.getGenre());
            pstmt.setString(3, movie.getDuration());
            pstmt.setString(4, movie.getDescription());
            pstmt.setString(5, movie.getTags());
            pstmt.setString(6, movie.getThumbnail());
            pstmt.setString(7, movie.getMovieTrailer());
            pstmt.setInt(8, movie.getMovieId());

            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteMovie(int movieId) {
        String sql = "DELETE FROM movies WHERE movie_id = ?";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, movieId);
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private Movie mapResultSetToMovie(ResultSet rs) throws SQLException {
        Movie movie = new Movie();
        movie.setMovieId(rs.getInt("movie_id"));
        movie.setMovieName(rs.getString("movie_name"));
        movie.setGenre(rs.getString("genre"));
        movie.setDuration(rs.getString("duration"));
        movie.setDescription(rs.getString("description"));
        movie.setTags(rs.getString("tags"));
        movie.setThumbnail(rs.getString("thumbnail"));
        movie.setMovieTrailer(rs.getString("movie_trailer"));
        
        Timestamp createdAt = rs.getTimestamp("created_at");
        Timestamp updatedAt = rs.getTimestamp("updated_at");
        
        movie.setCreatedAt(createdAt != null ? createdAt.toLocalDateTime() : null);
        movie.setUpdatedAt(updatedAt != null ? updatedAt.toLocalDateTime() : null);
        
        return movie;
    }

    public List<Movie> searchMoviesByName(String searchTerm) {
        List<Movie> movies = new ArrayList<>();
        String sql = "SELECT * FROM movies WHERE movie_name LIKE ? ORDER BY movie_name";

        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setString(1, "%" + searchTerm + "%");

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    movies.add(mapResultSetToMovie(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return movies;
    }
}