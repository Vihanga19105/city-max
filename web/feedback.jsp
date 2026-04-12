<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    String username = (String) session.getAttribute("username");

    if (role == null || !"user".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Feedback Page</title>
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
            <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
             <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
        <style>
            /* Base styles */
:root {
    --primary-bg: #1a0f2e;
    --secondary-bg: #2a1f3e;
    --accent-color: #4a3b89;
    --accent-hover: #5a4a99;
    --text-color: #ffffff;
    --purple-light: #9f8fc7;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background-color: var(--primary-bg);
    color: var(--text-color);
    line-height: 1.6;
    background: linear-gradient(rgba(0, 0, 0, 0.9),rgba(0, 0, 0, 0.9),rgba(0, 0, 0),rgba(0, 0, 0)), url(asset/images/marvel-movie-bg.jpg) no-repeat center fixed;
            background-size: cover;
            color: white !important;
}
/* Navbar Styling */

        /* Logo Styling */
        .logo {
            font-size: 50px;
            font-weight: bold;
            font-family:Garamond, serif;
            color: red;
            
        }

        /* Center Navigation Links */
        .navbar-links {
            flex-grow: 1;
            display: flex;
            justify-content: center;
            list-style: none;
            margin: 0;
            padding: 0;
        }

        .navbar-links li {
            margin: 0 15px;
        }

        .navbar-links a {
            text-decoration: none;
            color: #fff;
            font-size: 16px;
            transition: color 0.3s ease;
        }

        .navbar-links a:hover {
            color: red;
        }

        /* Right-Side Buttons */
        .navbar-buttons {
            display: flex;
            align-items: center; /* Align buttons with nav links */
            gap: 15px;
        }

        .navbar-buttons .btn {
            padding: 10px 20px; /* Increased width */
            background: red;
            color: #fff;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .navbar-buttons .btn:hover {
            background: white;
            color: red;
        }

        .navbar-buttons a {
            text-decoration: none;
            color: #fff;
            font-size: 16px;
            transition: color 0.3s ease;
        }

        .navbar-buttons a:hover {
            color: red;
        }

        /* Mobile Menu Icon */
        .menu-icon {
            display: none;
            font-size: 24px;
            color: #fff;
            cursor: pointer;
        }

        /* Mobile Menu */
        .mobile-menu {
            display: none;
            flex-direction: column;
            align-items: center;
            background: rgba(255, 255, 255, 0.2);
            position: fixed;
            top: 60px;
            right: 20px;
            padding: 10px 20px;
            border-radius: 10px;
            backdrop-filter: blur(10px);
            z-index: 1000;
        }

        .mobile-menu a {
            margin: 10px 0;
            color: #fff;
            text-decoration: none;
            font-size: 16px;
            transition: color 0.3s ease, background-color 0.3s ease;
        }

        .mobile-menu a:hover {
            color: red;
        }

        .mobile-menu.show {
            display: flex;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .navbar-links {
                display: none; /* Hide navigation links */
            }

            .navbar-buttons {
                display: none; /* Hide right-side buttons */
            }

            .menu-icon {
                display: block; /* Show menu icon */
            }
        }
        /* Navbar Styling end */
/* Feedback Form */
.feedback-section {
    padding: 4rem 0;
}
.feedback-section .container{
    
  padding-top: 50px; /* Adjust the value as needed */
}



.feedback-section h1 {
    text-align: center;
    font-size: 2.5rem;
    margin-bottom: 3rem;
}

.feedback-form {
    max-width: 600px;
    margin: 0 auto;
}

.form-group {
    margin-bottom: 1.5rem;
}

.form-group label {
    display: block;
    font-size: 1.1rem;
    font-weight: bold;
    margin-bottom: 0.5rem;
    letter-spacing: 0.05em;
}

.form-group input,
.form-group textarea {
    width: 100%;
    padding: 0.75rem;
    border: none;
    border-radius: 4px;
    background-color: white;
}

.form-group textarea {
    resize: vertical;
    min-height: 120px;
}

.btn-submit {
    display: block;
    margin: 2rem auto;
    padding: 0.75rem 3rem;
    background-color: red;
    color: var(--text-color);
    border: none;
    border-radius: 4px;
    font-size: 1.1rem;
    font-weight: 600;
    cursor: pointer;
    transition: background-color 0.3s;
}

.btn-submit:hover {
    background-color: var(--accent-hover);
}
/* Feedback Section response */
@media (max-width: 768px) {
    .feedback-section {
        padding: 2rem 1rem; /* Adjust padding for smaller screens */
    }

    .feedback-section h1 {
        font-size: 1.8rem; /* Reduce heading size */
        margin-bottom: 2rem;
    }

    .feedback-form {
        max-width: 100%; /* Ensure form takes full width */
        padding: 0 1rem; /* Add padding for better spacing */
    }

    .form-group {
        margin-bottom: 1rem; /* Reduce spacing between fields */
    }

    .form-group label {
        font-size: 1rem; /* Adjust label size */
    }

    .form-group input,
    .form-group textarea {
        font-size: 1rem; /* Ensure input fields are legible */
        padding: 0.5rem; /* Adjust padding for smaller screens */
    }

    .btn-submit {
        font-size: 1rem; /* Reduce button size */
        padding: 0.5rem 2rem;
    }
}
 .navbar a {
            text-decoration: none;
            color: #fff;
            font-size: 14px;
        }


        </style>
    </head>
    <body>
        <jsp:include page="partials/userNavbar.jsp" />
            
    <!-- Feedback Form -->
    <main class="feedback-section">
        <div class="container">
            <h1>FEEDBACK</h1>
            <form class="feedback-form" id="feedbackForm">
                <div class="form-group">
                    <label for="customerName">NAME</label>
                    <input type="text" name="customerName" id="customerName" required>
                </div>
                
                <div class="form-group">
                    <label for="feedbackText">Type Your Feedback</label>
                    <input name="feedbackText" id="feedbackText" required>
                </div>
                
                <div class="form-group">
                    <label for="rating">Rating (1 to 5):</label>
                    <input type="number" name="rating" id="rating" min="1" max="5" required>
                </div>
                
                
                <button type="submit" class="btn-submit">SUBMIT</button>
            </form>
        </div>
    </main>
        <script>
        $(document).ready(function () {
            $("#feedbackForm").submit(function (e) {
                e.preventDefault(); // Prevent default form submission
                
                // Collect form data
                const formData = $(this).serialize();

                // Send AJAX request
                $.ajax({
                    type: "POST",
                    url: "FeedbackServlet",
                    data: formData,
                    dataType: "json", // Expect JSON response from the server
                    success: function (response) {
                        console.log(response);
                        if (response.status === "success") {
                            Swal.fire({
                                icon: "success",
                                title: "Success",
                                text: response.message
                            });
                            $("#feedbackForm")[0].reset(); // Reset the form
                        } else {
                            Swal.fire({
                                icon: "error",
                                title: "Oops!",
                                text: response.message
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        Swal.fire({
                            icon: "error",
                            title: "Error",
                            text: "An unexpected error occurred!"
                        });
                        console.error("Error:", status, error);
                    }
                });
            });
        });
    </script>
    </body>
</html>
