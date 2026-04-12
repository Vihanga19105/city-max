
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Page</title>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
        <style>
             /* General Styles */
        body {
            position: relative;
            margin: 0;
            font-family: Arial, sans-serif;
            background: url('asset/images/bg-img.jpg');
            background-size: cover;
            color: #fff;
        }
/* Navbar Styling */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 30px;
            background: rgba(255, 255, 255, 0.2);
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
            backdrop-filter: blur(10px);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        /* Logo Styling */
        .logo {
            position: absolute;
            font-size: 50px;
            font-weight: bold;
            font-family:Garamond, serif;
            color: red;
            left: 20px;
            top:-100px;
            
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
#loginForm{
    width: 35%;
    color: white;
    background: rgb(21,21,22);
    background: linear-gradient(0deg, rgba(21,21,22,1) 10%, rgba(64,26,27,1) 35%, rgba(186,37,37,1) 50%, rgba(64,26,27,1) 65%, rgba(21,21,22,1) 90%);
    padding: 30px 50px;
    border-radius: 15px;
    margin-top: 100px;
    margin-bottom: 100px;
}

.inputTxt{
    width: 100%;    
    height: 35px;
    margin-top: 15px;
}

#fgtPwd p{
    width: 100%;
    text-align: right;
    margin-top: 5px;
    color: blue;
}

#fgtPwd{
    text-decoration: none;
}

#fgtPwd p:hover{
    color: rgb(134, 133, 136);
}

#txt{
    text-align: left;
    color: rgb(243, 243, 243);
    margin: 40px 0px;
}

.btn{
    width: 100%;
    margin-bottom: 15px;
    text-align: center;
    height: 50px;
    border: none;
    border-radius: 5px;
}

.btn i{
    margin-right: 8px;
}

.btn-submit{
    background-color: rgb(34, 34, 34);
    color: white;
}

.btn-submit:hover{
    scale: 1.02;
    background-color: black;
    cursor: pointer;
    transition: 0.2s;
}

.btn-facebook{
    background-color: rgb(47, 47, 173);
    color: white;
}

.btn-facebook:hover{
    scale: 1.02;
    background-color: rgb(7, 0, 146);
    cursor: pointer;
    transition: 0.2s;
}

.createAccLink{
    text-align: left;
    color: white;
    margin: 25px 0px;
}

.createAccLink a{
    color: white;
    text-decoration: underline;
}

.createAccLink a:hover{
    color: rgb(41, 41, 143);
}
@media (max-width: 768px) {
    /* Login Form Container */
    #loginForm {
        width: 90%; /* Make the form span most of the screen */
        padding: 20px 30px; /* Adjust padding for smaller screens */
        margin-top: 100px; /* Reduce top margin */
        margin-bottom: 50px; /* Adjust bottom margin */
    }

    /* Input Fields */
    .inputTxt {
        height: 40px; /* Slightly increase input height for better touch usability */
        margin-top: 10px; /* Reduce spacing between inputs */
    }

    /* Forgot Password Link */
    #fgtPwd p {
        font-size: 0.9rem; /* Adjust text size for smaller screens */
    }

    /* Text Section */
    #txt {
        font-size: 1rem; /* Adjust font size for readability */
        margin: 20px 0; /* Reduce vertical margins */
    }

    /* Buttons */
    .btn {
        height: 45px; /* Adjust button height for smaller devices */
        margin-bottom: 10px; /* Reduce spacing between buttons */
    }

    .btn i {
        margin-right: 5px; /* Adjust icon spacing */
    }

    /* Create Account Link */
    .createAccLink {
        text-align: center; /* Center-align the text for smaller screens */
        font-size: 0.9rem; /* Adjust font size */
        margin: 20px 0; /* Reduce vertical margins */
    }

    .createAccLink a {
        font-size: 0.9rem; /* Adjust link size */
    }
}

        </style>
    </head>
    <body>
 <div class="logo">CITY MAX</div>
    <center>
      <div id="loginForm">
        <form action="login" method="POST">
          <center>

            <h2>Login</h2>

            <input class="inputTxt" type="email" name="email" required placeholder="  Email address"> <br>
            <input class="inputTxt" type="password" name="password" required placeholder="  Password"> <br>
            <a id="fgtPwd" href="#"> <p>Forget Password ?</p> </a>

            <p id="txt">The credentials you entered are not associated with an account. Please check your email and/or password and try again.</p>

            <button type="submit" class="btn btn-submit"><h2>LOGIN</h2></button>
            <button class="btn btn-facebook"> <h3><i class="bi bi-facebook"></i>LOGIN WITH FACEBOOK</h3> </button>

            <p class="createAccLink">Don't you have account yet? <a href="./register.jsp">CREATE NEW</a> </p>
            
          </center>
        </form>
      </div>
    </center>
    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
    $(document).ready(function() {
        $("#loginForm").submit(function(event) {
            event.preventDefault(); // Prevent the default form submission
            
            var email = $("input[name='email']").val();
            var password = $("input[name='password']").val();

            // Perform AJAX request
            $.ajax({
                url: "login", // The servlet URL
                type: "POST",
                data: {
                    email: email,
                    password: password
                },
                success: function(response) {
                    if (response === "admin") {
                        window.location.href = "adminDashboard.jsp"; // Redirect to admin dashboard
                    } else if (response === "user") {
                        window.location.href = "welcome.jsp"; // Redirect to user dashboard
                    } else {
                        Swal.fire({
                            icon: 'error',
                            title: 'Login Failed',
                            text: 'Invalid email or password.'
                        });
                    }
                },
                error: function(xhr, status, error) {
                    Swal.fire({
                        icon: 'error',
                        title: 'An error occurred',
                        text: error
                    });
                }
            });
        });
    });
</script>


   



    <!-- end body -->
        
    </body>
</html>