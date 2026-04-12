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
    <title>Document</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style>
        body {
            background: linear-gradient(rgba(0, 0, 0, 0.9),rgba(0, 0, 0, 0.9),rgba(0, 0, 0),rgba(0, 0, 0)), url(asset/images/admin-bg.jpg) no-repeat center;
            background-size: cover;
        }
        .slide-up-container {
    position: relative;
    height: 50px;
    overflow: hidden;
}

.apply-btn {
    background-color: #147d78;
    color: #fff;
    border: none;
    transition: background-color 0.1s ease-in
}

    .apply-btn:hover {
        background-color: #10605c;
    }

.icon-box {
    background: linear-gradient(250deg, rgb(36 36 36) 12%, rgb(198 8 24) 100%);
}

.request-box-effect {
    transition: 0.25s ease-in-out
}

    .request-box:hover .request-box-effect {
        padding-left: 4px;
        padding-right: 4px;
    }


.profile-view-btn {
    background-color: #147d78;
    color: #fff;
    border: none;
    transition: 0.1s ease-in
}

.profile-view-btn:hover {
    background-color: #10605c;
}

.profile-edit-btn {
    background-color: #fff;
    color: #000;
    border: 1px solid #cacaca;
    transition: 0.1s ease-in
}

    .profile-edit-btn:hover {
        background-color: #ebebeb;
    }

.dtl-btn:hover {
    text-decoration: underline
}

.view-all-btn {
    transition: 0.2s ease-in
}

.view-all-btn:hover {
    color: #252525;
}

.circle {
    width: 50px;
    height: 50px;
    border-radius: 50%;
    overflow: hidden;
    display: flex;
    align-items: center;
    justify-content: center;
    
}

.circle-img {
    width: 100%;
    height: 100%;
    object-fit: contain;
}

.noti-box {
    transition: 0.1s ease-in-out
}
.noti-box:hover {
    background-color: #f5f5f5;
}
.navbar a {
            text-decoration: none;
            color: #fff;
            font-size: 14px;
        }
        
        .request-box div {
            background-color: #2d2d2d
        }

    </style>

</head>
<body class="position-relative vh-100 overflow-hidden">
<jsp:include page="partials/navbar.jsp" />

    <div class="container" style="margin-top: 100px;">
        <h5 class="text-white fw-bold">Dashboard</h5>
        <div class="row w-100 mt-4">
            <div class="col-12 col-sm-6 col-xl-3 mt-3 mt-xl-0 request-box" data-aos="fade-down" data-aos-delay="300">
                <a href="./view_movies.jsp">
                <div class="d-block py-3 px-3 rounded-2 text-dark" style="box-shadow: rgba(149, 157, 165, 0.2) 0px 8px 24px;">
                    <div class="request-box-effect d-flex justify-content-between align-items-center">
                        <div>
                            <div>
                                <label class="fs-16 text-white">Total Movie</label>
                            </div>
                        </div>
                        <div class="rounded-3 shadow px-3 py-2" style="background: linear-gradient(250deg, rgb(36 36 36) 12%, rgb(198 8 24) 100%)">
                            <label id="totalMovies" class="text-white fw-bold" style="font-size: 16px;">5</label>
                        </div>
                    </div>
                </div>
            </a>
            </div>
            
            <div class="col-12 col-sm-6 col-xl-3 mt-3 mt-xl-0 request-box" data-aos="fade-down" data-aos-delay="300">
                <a href="#">
                <div class="d-block py-3 px-3 rounded-2 text-dark" style="box-shadow: rgba(149, 157, 165, 0.2) 0px 8px 24px;">
                    <div class="request-box-effect d-flex justify-content-between align-items-center">
                        <div>
                            <div>
                                <label class="fs-16 text-white">Avilable Seats</label>
                            </div>
                        </div>
                        <div class="rounded-3 shadow px-3 py-2" style="background: linear-gradient(250deg, rgb(36 36 36) 12%, rgb(198 8 24) 100%)">
                            <label id="availableSeats" class="text-white fw-bold" style="font-size: 16px;"></label>
                        </div>
                    </div>
                </div>
            </a>
            </div>
            <div class="col-12 col-sm-6 col-xl-3 mt-3 mt-xl-0 request-box" data-aos="fade-down" data-aos-delay="300">
                <a href="#">
                <div class="d-block py-3 px-3 rounded-2 text-dark" style="box-shadow: rgba(149, 157, 165, 0.2) 0px 8px 24px;">
                    <div class="request-box-effect d-flex justify-content-between align-items-center">
                        <div>
                            <div>
                                <label class="fs-16 text-white">Booked</label>
                            </div>
                        </div>
                        <div class="rounded-3 shadow px-3 py-2" style="background: linear-gradient(250deg, rgb(36 36 36) 12%, rgb(198 8 24) 100%)">
                            <label id="bookedSeats" class="text-white fw-bold" style="font-size: 16px;">5</label>
                        </div>
                    </div>
                </div>
            </a>
            </div>
            <div class="col-12 col-sm-6 col-xl-3 mt-3 mt-xl-0 request-box" data-aos="fade-down" data-aos-delay="300">
                <a href="./visualization.jsp">
                <div class="d-block py-3 px-3 rounded-2 text-dark" style="box-shadow: rgba(149, 157, 165, 0.2) 0px 8px 24px;">
                    <div class="request-box-effect d-flex justify-content-between align-items-center">
                        <div>
                            <div>
                                <label class="fs-16 text-white">Total Feedback</label>
                            </div>
                        </div>
                        <div class="rounded-3 shadow px-3 py-2" style="background: linear-gradient(250deg, rgb(36 36 36) 12%, rgb(198 8 24) 100%)">
                            <label id="totalFeedback" class="text-white fw-bold" style="font-size: 16px;"></label>
                        </div>
                    </div>
                </div>
            </a>
            </div>
        </div>
    </div>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    $(document).ready(function () {
        function fetchDashboardData() {
            // Add a timestamp to avoid caching issues
            var urlWithTimestamp = './AdminDashboardServlet?t=' + new Date().getTime();

            // Fetch data using AJAX
            $.ajax({
                url: urlWithTimestamp, // Servlet URL with timestamp
                method: 'GET',
                dataType: 'json',
                success: function (response) {
                    console.log(response.totalMovies);
                    $('#totalMovies').text(response.totalMovies);
                    $('#totalFeedback').text(response.totalFeedback);
                    $('#bookedSeats').text(response.bookedSeats);
                    $('#availableSeats').text(response.availableSeats);
                },
                error: function (error) {
                    console.error('Error fetching dashboard data:', error);
                }
            });
        }

        // Call the function to fetch dashboard data on page load
        fetchDashboardData();
    });
</script>


</body>
</html>
