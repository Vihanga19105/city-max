package com.movieapp.model;

import java.time.LocalDateTime;

public class Movie {
    // Database table columns
    private int movieId;
    private String movieName;
    private String genre;
    private String duration;
    private String description;
    private String tags;
    private String thumbnail;
    private String movieTrailer;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;


    public Movie() {
    }

    public Movie(int movieId, String movieName, String genre, String duration, 
                 String description, String tags, String thumbnail, 
                 String movieTrailer, LocalDateTime createdAt, LocalDateTime updatedAt) {
        this.movieId = movieId;
        this.movieName = movieName;
        this.genre = genre;
        this.duration = duration;
        this.description = description;
        this.tags = tags;
        this.thumbnail = thumbnail;
        this.movieTrailer = movieTrailer;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public int getMovieId() {
        return movieId;
    }

    public void setMovieId(int movieId) {
        this.movieId = movieId;
    }

    public String getMovieName() {
        return movieName;
    }

    public void setMovieName(String movieName) {
        this.movieName = movieName;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public String getDuration() {
        return duration;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getTags() {
        return tags;
    }

    public void setTags(String tags) {
        this.tags = tags;
    }

    public String getThumbnail() {
        return thumbnail;
    }

    public void setThumbnail(String thumbnail) {
        this.thumbnail = thumbnail;
    }

    public String getMovieTrailer() {
        return movieTrailer;
    }

    public void setMovieTrailer(String movieTrailer) {
        this.movieTrailer = movieTrailer;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }

    @Override
    public String toString() {
        return "Movie{" +
                "movieId=" + movieId +
                ", movieName='" + movieName + '\'' +
                ", genre='" + genre + '\'' +
                ", duration='" + duration + '\'' +
                ", description='" + description + '\'' +
                ", tags='" + tags + '\'' +
                ", thumbnail='" + thumbnail + '\'' +
                ", movieTrailer='" + movieTrailer + '\'' +
                ", createdAt=" + createdAt +
                ", updatedAt=" + updatedAt +
                '}';
    }
}