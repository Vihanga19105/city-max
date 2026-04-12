<%@ page import="javax.servlet.http.*, javax.servlet.*"%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<html>
<head>
    <title>Delete Movie</title>
</head>
<body>
    <h1>Are you sure you want to delete this movie?</h1>
    <!-- Button to trigger movie deletion -->
<button onclick="deleteMovie(25)">Delete Movie</button>

    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
function deleteMovie(movieId) {
    $.ajax({
        url: 'DeleteMovieServlet',  // Make sure this URL is correct
        type: 'POST',              // Using POST method
        data: { movie_id: movieId }, // Send movie_id as data
        success: function(response) {
            alert(response);  // Handle the success message
            // You can update the UI, refresh the list, etc.
        },
        error: function(xhr, status, error) {
            alert("Error: " + error); // Handle errors here
        }
    });
}


    </script>
</body>
</html>
