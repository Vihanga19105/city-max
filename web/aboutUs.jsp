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
        <title>About Page</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style>
              /* General Styles */
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(rgba(0, 0, 0, 0.9),rgba(0, 0, 0, 0.9),rgba(0, 0, 0),rgba(0, 0, 0)), url(asset/images/marvel-movie-bg.jpg) no-repeat center fixed;
            background-size: cover;
            color: #fff;
        }

        /* Logo Styling */
        .logo {
            font-size: 50px;
            font-weight: bold;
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
        
            .ph{
                color:white;
                position: relative;
                left:50px;
                bottom: 40px;
                font-family: 'Times New Roman', serif;
                font-size: 20px;
                text-align-all: justify;
           
            }
            .white{
                color:white;
                    position:relative;
                    left:50px;
                    bottom:40px;
                    font-family: 'Rubik Mono One';
            }
            .black{
                text-align-all: justify;
                background-color: black;
                height: 400px;
               padding: 50px;
               margin: 100px;
               margin-top: 150px;
                  
               
            }
            .first{
                float:left;
                color: white;
                width:550px;
                position:relative;
                left: 50px;
                bottom: 20px;
                    
                
            }
            .second{
                float:left;
                color: white;
                width: 550px;
                position:relative;
                left: 50px;
               bottom: 20px;
                    
                    

            }
            .ph2{
                font-family: 'Times New Roman', serif;
                font-size: 17px;
            
            }
            h2{
                font-family:  Garamond, serif;
                font-weight: bold;
                
              }
              /* Responsive Design for max-width: 768px */
@media (max-width: 768px) {
    .black {
        margin: 10px;
        padding: 10px;
    }

    .first, .second {
        float: none;
        width: 100%; /* Full width for smaller screens */
        margin: 10px 0;
    }

    .ph {
        left: 0;
        bottom: 0;
        font-size: 18px; /* Adjust font size */
        text-align: justify;
    }

    .white {
        left: 0;
        bottom: 0;
        text-align: center;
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

    
      <!-- Navigation Bar end -->
        
         <div class="black">
        <h1 class="white">ABOUT US</h1>
        <P class="ph">
            City Max Movie Theater in Sri Lanka is transforming the cinema experience by combining traditional charm with modern technology and comfort. <br>
            The theater offers an exciting and effortless entertainment experience, matching international standards. With premium screens, quality audio equipment and comfortable chair.The movie experience is unforgettable for all ages. City Max is a presentation resort offering more exciting offerings.



        </P>
        <div class="first">
        <h2>Vision</h2>
        <p class="ph2">
            To be the first multi-sensory luxury entertainment firm in Sri Lanka that <br>
            offers clients from all walks of life innovative solutions, challenging <br>
          industry norms.
        </p>
        </div>
        
        
        <div class="second">
            <h2>Mission</h2>
        <p class="ph2">
            to provide a range of varied, satisfying experiences to consumers via <br>
            a portfolio of brands propelled by an encouraging corporate culture that <br>
            seeks to optimize value for all parties involved.
        </p>
        </div>
        
        
        </div>
    </body>
</html>
