<%@ page import="java.sql.*, javax.servlet.http.*, javax.servlet.*"%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<html>
<head>
    <title>Edit Movie</title>
</head>
<body>
    <h1>Edit Movie</h1>
<div id="loadingMessage" style="display: none;">Updating...</div>

    <form id="editMovieForm">
    <input type="hidden" name="movie_id" value="${movieId}" />
    <input type="text" name="movie_name" value="${movie_name}" required />
    <input type="text" name="genre" value="${genre}" required />
    <textarea name="description" required>${description}</textarea>
    <input type="text" name="duration" value="${duration}" required />
    <input type="text" name="tags" value="${tags}" />
    <input type="text" name="trailer" value="${trailer}" />
    <button type="button" id="updateMovieBtn">Update Movie</button>
</form>

        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        $(document).ready(function () {
    $("#updateMovieBtn").on("click", function () {
        // Show loading message
        $("#loadingMessage").show();

        // Collect form data
        var formData = $("#editMovieForm").serialize();

        // Send AJAX request
        $.ajax({
            url: 'EditMovieServlet',
            type: 'POST',
            data: formData,
            success: function (response) {
                // Hide loading message
                $("#loadingMessage").hide();
                // Handle the response from the server
                alert(response);
            },
            error: function (xhr, status, error) {
                // Hide loading message
                $("#loadingMessage").hide();
                // Handle error
                alert("Error updating movie: " + error);
            }
        });
    });
});

    </script>
</body>
</html>
