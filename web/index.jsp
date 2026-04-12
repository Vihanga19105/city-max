<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style>
        body {
            background-color: #000;
        }
        .landing {
            background: linear-gradient(rgba(0, 0, 0, 0.6),rgba(0, 0, 0, 0.6),rgba(0, 0, 0, 0.6),rgba(0, 0, 0)), url(asset/images/movie-collection-bg1.jpg) no-repeat;
            background-size: cover;
        }
        .navbar a {
            text-decoration: none;
            color: #fff;
            font-size: 14px;
        }
        .movie-box {
            height: 250px;
            position: relative;
            overflow: hidden;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .movie-box:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.4);
        }

        .thumbnail {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s ease;
        }

        .movie-box:hover .thumbnail {
            transform: scale(1.1);
        }

        .movie-info {
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            background: rgba(0, 0, 0, 0.7);
            color: white;
            padding: 20px;
            opacity: 0;
            transform: translateY(100%);
            transition: transform 0.3s ease, opacity 0.3s ease;
        }

        .movie-box:hover .movie-info {
            opacity: 1;
            transform: translateY(0);
        }

        .movie-name {
            margin: 0 0 10px;
            font-size: 18px;
            font-weight: bold;
        }

        .category, .duration {
            margin: 0;
            font-size: 14px;
        }
    </style>

</head>
<body class="position-relative">
    <div class="position-fixed w-100 d-flex align-items-center justify-content-between px-4 py-2" style="background: rgba(0, 0, 0, 0.5);">
        <h2 class=" fw-bold text-danger m-0" style="top: 10px; left: 30px;">CITYMAX</h2>
        <div class="d-flex align-items-center gap-5">
            <div class="navbar d-flex align-items-center gap-4 text-decoration-none">
                
                <%
                    if (username != null) {
                %>
                <a href="./welcome.jsp">HOME</a>
                <a href="./movies.html">MOVIES</a>
                <a href="#">BUY TICKETS</a>
                <a href="./location.jsp">LOCATION</a>
                <a href="./aboutUs.jsp">ABOUT US</a>
                <a href="./feedback.jsp">FEEDBACK</a>

                    <a href="logout">SIGN OUT</a>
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
        </div>
    </div>
    <div class="landing d-flex flex-column align-items-center justify-content-center vh-100">
        <h1 class="text-white fw-bold text-center">Experience Magic on Screen</br> Book Your Ticket to Adventure</h1>
        <div class="d-flex justify-content-center mt-2 gap-1">
            <a href="login.jsp" class="px-4 py-2 border-0 rounded-2 bg-danger text-white"  style="text-decoration: none">Login</a>
            <a href="register.jsp" class="px-4 py-2 border-0 rounded-2 bg-danger-subtle text-dark"  style="text-decoration: none">Sign up</a>    
        </div>      
    </div>
    <div class="container vh-100 d-flex flex-column mt-5 w-100">
        <h5 class="text-white">Trending Movie</h5>
        <div class="row w-100 mt-4">
            <div class="col-2">
                <div class="movie-box">
                    <img src="https://i.pinimg.com/736x/fd/5e/66/fd5e662dce1a3a8cd192a5952fa64f02--classic-poster-classic-movies-posters.jpg" alt="Movie Thumbnail" class="thumbnail">
                    <div class="movie-info">
                        <h3 class="movie-name">Movie Title</h3>
                        <p class="category">Category: Action</p>
                        <p class="duration">Duration: 2h 30m</p>
                    </div>
                </div>        
            </div>
            <div class="col-2">
                <div class="movie-box">
                    <img src="https://m.media-amazon.com/images/I/91xWCYsZ8IL.jpg" alt="Movie Thumbnail" class="thumbnail">
                    <div class="movie-info">
                        <h3 class="movie-name">Movie Title</h3>
                        <p class="category">Category: Action</p>
                        <p class="duration">Duration: 2h 30m</p>
                    </div>
                </div>        
            </div>
            <div class="col-2">
                <div class="movie-box">
                    <img src="https://i.ebayimg.com/images/g/XR0AAOSwI2hi3yAv/s-l1200.jpg" alt="Movie Thumbnail" class="thumbnail">
                    <div class="movie-info">
                        <h3 class="movie-name">Movie Title</h3>
                        <p class="category">Category: Action</p>
                        <p class="duration">Duration: 2h 30m</p>
                    </div>
                </div>        
            </div>
            <div class="col-2">
                <div class="movie-box">
                    <img src="https://i0.wp.com/moviegalleri.net/wp-content/uploads/2023/05/NTR30-Devara-Movie-First-Look-Poster-HD.jpg?resize=768%2C1152&ssl=1" alt="Movie Thumbnail" class="thumbnail">
                    <div class="movie-info">
                        <h3 class="movie-name">Movie Title</h3>
                        <p class="category">Category: Action</p>
                        <p class="duration">Duration: 2h 30m</p>
                    </div>
                </div>        
            </div>
            <div class="col-2">
                <div class="movie-box">
                    <img src="https://wallpapers.com/images/high/deadpool-3-movie-poster-portals-rp2oz393eex7vrgu.webp" alt="Movie Thumbnail" class="thumbnail">
                    <div class="movie-info">
                        <h3 class="movie-name">Movie Title</h3>
                        <p class="category">Category: Action</p>
                        <p class="duration">Duration: 2h 30m</p>
                    </div>
                </div>        
            </div>
            <div class="col-2">
                <div class="movie-box">
                    <img src="https://c1.wallpaperflare.com/preview/620/74/344/thejoker-action-batman-movie.jpg" alt="Movie Thumbnail" class="thumbnail">
                    <div class="movie-info">
                        <h3 class="movie-name">Movie Title</h3>
                        <p class="category">Category: Action</p>
                        <p class="duration">Duration: 2h 30m</p>
                    </div>
                </div>        
            </div>
        </div>
    </div>
</body>
</html>
