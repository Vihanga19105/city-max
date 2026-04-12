<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register Page</title>
        <style>
             /* General Styles */
        body {
            position: relative;
            margin: 0;
            font-family: Arial, sans-serif;
            background: url('asset/images/bg-img.jpg');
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
            top:-140px;
            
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
#registerForm{
    width: 40%;
    color: white;
    background: rgb(4,0,8);
    background: linear-gradient(0deg, rgba(4,0,8,1) 10%, rgba(186,37,37,1) 50%, rgba(4,0,8,1) 90%);
    padding: 30px 70px;
    border-radius: 15px;
    margin-top: 150px;
    margin-bottom: 50px;
}

.txtInput{
    width: 100%;
    height: 38px;
    margin-bottom: 15px;
    font-family: 'Times New Roman', Times, serif;
}

.genderSelector{
    text-align: left;
    margin-bottom: 15px;
}

.genderSelector input{
    margin-left: 30px;
    margin-right: 10px;
}

.mobileNumber{
    text-align: left;
    display: flex;
    margin-top: 5px;
}

.mobileNumber span{
    padding-top: 7px;
}

.mobileNumber input{
    margin-left: 10px;
    margin-top: -5px;
}

.submitBtn{
    width: 100%;
    height: 35px;
    background-color: blue;
    font-weight: bold;
    color: white;
    border: none;
    border-radius: 5px;
}

.submitBtn:hover{
    background-color:rgba(0, 0, 255, 0.65);
    transition: 0.15s;
}

.existingUser{
    color: white;
    text-align: left;
    margin-top: 15px;
}

.existingUser a{
    color: white;
    font-weight: bold;
    text-decoration: underline;
}

.existingUser a:hover{
    color: rgb(45, 45, 161) ;
}

@media (max-width: 768px) {
    /* Register Form Container */
    #registerForm {
        width: 90%; /* Adjust form width to fit smaller screens */
        padding: 20px 40px; /* Reduce padding for compactness */
        margin-top: 100px; /* Adjust top margin for mobile devices */
        margin-bottom: 30px; /* Reduce bottom margin */
    }

    /* Input Fields */
    .txtInput {
        height: 40px; /* Slightly increase input height for better usability */
        margin-bottom: 10px; /* Reduce spacing between inputs */
        font-size: 0.9rem; /* Adjust font size for readability */
    }

    /* Gender Selector */
    .genderSelector {
        text-align: left;
        margin-bottom: 10px; /* Reduce spacing */
        font-size: 0.9rem; /* Adjust font size */
    }

    .genderSelector input {
        margin-left: 10px; /* Adjust input spacing */
    }

    /* Mobile Number Section */
    .mobileNumber {
        flex-direction: column; /* Stack elements vertically */
        text-align: left; /* Maintain alignment */
        margin-top: 10px;
    }

    .mobileNumber span {
        padding-top: 5px; /* Adjust padding for better alignment */
    }

    .mobileNumber input {
        margin-left: 0; /* Remove left margin for better alignment */
        margin-top: 5px; /* Adjust spacing */
    }

    /* Submit Button */
    .submitBtn {
        height: 45px; /* Slightly increase button size for touchscreens */
        font-size: 1rem; /* Adjust font size */
    }

    /* Existing User Section */
    .existingUser {
        font-size: 0.9rem; /* Adjust text size */
        margin-top: 20px; /* Adjust margin for compact layout */
        text-align: center; /* Center-align the text for smaller screens */
    }

    .existingUser a {
        font-size: 0.9rem; /* Adjust link font size */
    }
}

        </style>
    </head>
    <body>
 <div class="logo">CITY MAX</div>
    <center>
      <div id="registerForm">
        <form action="register" method="post" onsubmit="return validateForm()">       
            <center>

                <p>Enter your details below to register</p>

                <!-- Username Input -->
                <input class="txtInput" type="text" id="username" name="username" required placeholder="  Your Name">
                <div id="usernameError" class="error-message"></div>

                <!-- Email Input -->
                <input class="txtInput" type="email" id="email" name="email" required placeholder="  Email Address">
                <div id="emailError" class="error-message"></div>

                <!-- Password Input -->
                <input class="txtInput" type="password" id="password" name="password" required placeholder="  Your Password">
                <div id="passwordError" class="error-message"></div>

                <button class="submitBtn" type="submit"> CREATE </button>

                <div class="existingUser">
                    <p>Existing User? <a href="./login.jsp"> LOGIN</a></p>
                </div>

            </center>
        </form>
      </div>
    </center>

<script>
    // Function to validate the form
    function validateForm() {
        // Clear previous error messages
        clearErrors();

        var isValid = true;

        // Username Validation
        var username = document.getElementById('username').value;
        if (username.trim() === "") {
            document.getElementById('usernameError').innerText = "Username is required!";
            isValid = false;
        }

        // Email Validation
        var email = document.getElementById('email').value;
        var emailRegex = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,6}$/;
        if (email.trim() === "") {
            document.getElementById('emailError').innerText = "Email is required!";
            isValid = false;
        } else if (!emailRegex.test(email)) {
            document.getElementById('emailError').innerText = "Please enter a valid email address!";
            isValid = false;
        }

        // Password Validation
        var password = document.getElementById('password').value;
        if (password.trim() === "") {
            document.getElementById('passwordError').innerText = "Password is required!";
            isValid = false;
        } else if (password.length < 6) {
            document.getElementById('passwordError').innerText = "Password must be at least 6 characters!";
            isValid = false;
        }

        return isValid;
    }

    // Function to clear all error messages
    function clearErrors() {
        document.getElementById('usernameError').innerText = "";
        document.getElementById('emailError').innerText = "";
        document.getElementById('passwordError').innerText = "";
    }
</script>

<style>
    .error-message {
        color: red;
        font-size: 12px;
        margin-top: 5px;
    }
</style>



    <!-- end body -->
    </body>
</html>
