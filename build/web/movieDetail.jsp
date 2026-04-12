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
    <title>Movie Details</title>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style>
    body {
      font-family: Arial, sans-serif;
      margin: 0;
      padding: 0;
      background: linear-gradient(rgba(0, 0, 0, 0.9),rgba(0, 0, 0, 0.9),rgba(0, 0, 0),rgba(0, 0, 0)), url(asset/images/marvel-movie-bg.jpg) no-repeat center fixed;
      background-size: cover;
    }
    header {
      background-color: rgba(255, 255, 255, 0.2);
      padding: 10px 30px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      backdrop-filter: blur(10px);
      position: sticky;
      top: 0;
      z-index: 1000;
    }
    header h1 {
      color:red;
      font-size: 24px;
    }
    .container {
      padding: 20px;
    }
    .movie-header {
      display: flex;
      align-items: flex-start;
      gap: 20px;
    }
    .movie-header img {
      width: 500px;
      
      border-radius: 10px;
    }
    .movie-details {
      flex: 1;
    }
    .movie-details h2 {
      font-size: 28px;
      margin-bottom: 10px;
    }
    .movie-details p {
      margin: 5px 0;
      color: #cccccc;
    }
    .tabs {
      margin-top: 20px;
      display: flex;
    }
    .tab {
      padding: 10px 20px;
      background-color: #333333;
      color: red;
      border-radius: 5px;
      margin-right: 10px;
      cursor: pointer;
    }
    .tab.active {
      background-color: red;
      color: #fff;
    }
    .section {
      margin-top: 20px;
      background-color: #262626;
      padding: 20px;
      border-radius: 10px;
    }
    .section h3 {
      margin-bottom: 10px;
      color: red;
    }
    .cinema {
      margin-bottom: 20px;
    }
    .cinema h4 {
      margin-bottom: 10px;
      color: #ffffff;
    }
    .showtimes {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
    }
    .showtime {
      padding: 10px;
      background-color: #333333;
      border-radius: 5px;
      cursor: pointer;
      color: #ffffff;
      transition: background-color 0.3s;
    }
    .showtime:hover {
      background-color: red;
      color: #fff;
    }
    footer {
      text-align: center;
      padding: 15px;
      background-color: #000000;
      color: #ffffff;
      margin-top: 20px;
    }
    
    
  /* Responsive Design */
  @media (max-width: 768px) {
    .movie-header {
      flex-direction: column;
      align-items: center;
      text-align: center;
    }
    .movie-header img {
      width: 150px;
      margin-bottom: 10px;
    }
    .movie-details {
      align-items: center;
    }
    .tabs {
      flex-wrap: wrap;
      justify-content: center;
    }
    .section {
      padding: 15px;
    }
    .showtimes {
      justify-content: center;
      gap: 8px;
    }
    .cinema h4 {
      font-size: 16px;
    }
    .showtime {
      padding: 8px;
    }
  }

  @media (max-width: 480px) {
    header h1 {
      font-size: 18px;
    }
    header input {
      width: 100%;
      margin-top: 10px;
    }
    .movie-header img {
      width: 100px;
    }
    .movie-details h2 {
      font-size: 20px;
    }
    .movie-details p {
      font-size: 14px;
    }
    .tab {
      padding: 8px;
      font-size: 14px;
    }
    .showtime {
      font-size: 12px;
    }
    footer p {
      font-size: 12px;
    }
  }
</style>

</head>
<body>
    <jsp:include page="partials/userNavbar.jsp" />

<div class="container" style="margin-top: 80px">
  <div class="movie-header d-flex align-items-center justify-content-between">
      <div class="d-flex gap-4">
          <img id="movie-thumbnail" alt="Movie Poster" style="width: 200px">
        <div class="movie-details">
          <h2 style="font-weight: bold; color: #fff !important" id="movie-name"></h2>
          <p></p>
          <p id="movie-genre"></p>
          <p id="movie-duration"></p>
          <p id="movie-release-date"></p>
          <p id="movie-description"></p>
        </div>
      </div>
      <div class="mt-3">
        <video autoplay class="rounded-4" id="movie-trailer" controls style="max-width: 100%; height: 280px;">
                     type="video/mp4">
                    Your browser does not support the video tag.
            </video>
       </div>
    
  </div>

  <div class="tabs">
    <button id="reserve-button" class="tab active rounded-5 border-0">Buy Ticket</button>
   
  </div>

  <div class="section">
    <h3>SHOW TIMES</h3>
    <div class="cinema">
      <h4>CITY MAX One Galle Face Mall</h4>
      <p>Price Range: LKR 1100 - 3350</p>
      <div class="showtimes">
        <div class="showtime">10:00 AM</div>
        <div class="showtime">1:30 PM</div>
        <div class="showtime">5:00 PM</div>
        <div class="showtime">7:30 PM</div>
        <div class="showtime">10:00 PM</div>
      </div>
    </div>
    <div class="cinema">
      <h4>CITY MAX Colombo City Center</h4>
      <p>Price Range: LKR 1200 - 3500</p>
      <div class="showtimes">
        <div class="showtime">11:00 AM</div>
        <div class="showtime">3:00 PM</div>
        <div class="showtime">6:30 PM</div>
        <div class="showtime">9:30 PM</div>
      </div>
    </div>
  </div>
</div>


    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        $(document).ready(function () {
    // Get movieId from the URL query string
    const urlParams = new URLSearchParams(window.location.search);
    const movieId = urlParams.get('movieId');
    if (!movieId) {
        console.error("Movie ID is missing in the URL.");
        return;
    }
    
    // Fetch movie details by movieId
    $.ajax({
        url: './MovieDetailsServlet',
        method: 'GET',
        data: { movieId: movieId },
        dataType: 'json',
        success: function (movie) {
            console.log(movie.trailer_url);
            $('#movie-name').text(movie.name);
            $('#movie-thumbnail').attr('src', movie.thumbnail_url); 
            $('#movie-genre').text("Genre: " + movie.genre);
            $('#movie-description').text("Description: " + movie.description);
            $('#movie-release-date').text("Release Date: " + movie.release_date);
            $('#movie-duration').text("Duration: " + movie.duration);
            $('#movie-trailer').attr('src', movie.trailer_url); 
            
            // Add trailer video
            $('#movie-trailer').html(`
                <video id="trailer-video" controls style="max-width: 100%; height: auto;">
                    <source src="${movie.trailer_url}" type="video/mp4">
                    Your browser does not support the video tag.
                </video>
            `);
            
            $('#reserve-button').click(function () {
                window.location.href = './reservation.jsp?movieId=' + movieId + '&movieName=' + encodeURIComponent(movie.name);
            });
        },
        error: function (error) {
            console.error("Error fetching movie details:", error);
        }
    });
});
    </script>
</body>
</html>
