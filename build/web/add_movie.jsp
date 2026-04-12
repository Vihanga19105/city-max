<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    String username = (String) session.getAttribute("username");

    if (role == null || !"admin".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Movie</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body {
                background-color: #121212;
            }
            .navbar a {
            text-decoration: none;
            color: #fff;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="position-fixed w-100 d-flex align-items-center justify-content-between px-4 py-2" style="background: rgba(0, 0, 0, 0.5); top: 0">
        <h2 class=" fw-bold text-danger m-0" style="top: 10px; left: 30px;">CITYMAX</h2>
        <div class="d-flex align-items-center gap-5">
            <div class="navbar d-flex align-items-center gap-4 text-decoration-none">
                

                <%
                    if (username != null) {
                %>
                    <!-- Show 'Sign Out' if user is logged in -->
                    <a href="./adminDashboard.jsp">HOME</a>
                <a href="./movies">MOVIES</a>
                <a href="#">BUY TICKETS</a>
                <a href="#">LOCATION</a>
                <a href="./aboutUs.jsp">ABOUT US</a>
                <a href="./feedback.jsp">FEEDBACK</a>
                    <a href="logout.jsp">SIGN OUT</a>
                <%
                    } else {
                %>
                    <!-- Show 'Sign In' and 'Sign Up' if no user is logged in -->
                    <a href="login.jsp">SIGN IN</a>
                    <a href="register.jsp">SIGN UP</a>
                <%
                    }
                %>
            </div>

            <h5 class="text-white m-0" style="right: 30px; top: 10px; ">Welcome, <%= username %>!</h5>
        </div>
    </div>
    <div class="container mt-5 d-flex align-items-center justify-content-center">
        <div class="card shadow w-50">
            <div class="card-header bg-primary text-white">
                <h3 class="text-center mb-0">Add Movie</h3>
            </div>
            <div class="card-body">
                <form id="addMovieForm" enctype="multipart/form-data">
    <div class="mb-3">
        <label for="name" class="form-label">Movie Name:</label>
        <input type="text" class="form-control" id="name" name="name" placeholder="Enter movie name" required>
    </div>
    <div class="mb-3">
        <label for="category" class="form-label">Category:</label>
        <input type="text" class="form-control" id="category" name="category" placeholder="Enter category" required>
    </div>
    <div class="mb-3">
        <label for="description" class="form-label">Description:</label>
        <textarea class="form-control" id="description" name="description" rows="4" placeholder="Enter movie description" required></textarea>
    </div>
    <div class="mb-3">
        <label for="time_period" class="form-label">Time Period:</label>
        <input type="text" class="form-control" id="time_period" name="time_period" placeholder="Enter time period (e.g., 2h 30m)">
    </div>
    <div class="mb-3">
        <label for="tags" class="form-label">Tags:</label>
        <input type="text" class="form-control" id="tags" name="tags" placeholder="Enter tags (comma-separated)">
    </div>
    <div class="mb-3">
        <label for="thumbnail" class="form-label">Thumbnail (Image):</label>
        <input type="file" class="form-control" id="thumbnail" name="thumbnail" accept="image/*" required>
    </div>
    <div class="mb-3">
        <label for="trailer" class="form-label">Movie Trailer (URL):</label>
        <input type="text" class="form-control" id="trailer" name="trailer" placeholder="Enter trailer URL" required>
    </div>
    <div class="d-flex justify-content-end">
        <button type="reset" class="btn btn-secondary me-2">Reset</button>
        <button type="button" id="submitBtn" class="btn btn-primary">Add Movie</button>
    </div>
</form>

            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/js/bootstrap.bundle.min.js" integrity="sha512-AiT/3Bm5mJh2xQ5tfFFf7m4dE3zSbdZwNzqwt7v6dj6C6cI+F3QGz8pyPjNfHVnCboDclR/6pIfz8H7chpRc/Q==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
    $(document).ready(function () {
        $('#submitBtn').click(function () {
            var form = $('#addMovieForm')[0];
            var formData = new FormData(form);

            $.ajax({
                url: 'AddMovieServlet',
                type: 'POST',
                data: formData,
                processData: false,
                contentType: false,
                success: function (response) {
                    // Display success response
                    Swal.fire({
                        icon: 'success',
                        title: 'Success',
                        text: response,
                        confirmButtonText: 'OK'
                    }).then(() => {
                        // Reset form after success
                        $('#addMovieForm')[0].reset();
                    });
                },
                error: function (xhr, status, error) {
                    // Display error response
                    Swal.fire({
                        icon: 'error',
                        title: 'Error',
                        text: 'Failed to add movie. Please try again.',
                        confirmButtonText: 'OK'
                    });
                }
            });
        });
    });
</script>

</body>
</html>
