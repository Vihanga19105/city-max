<%
    String role = (String) session.getAttribute("role");
    String username = (String) session.getAttribute("username");

    if (role == null || !"admin".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title></title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style>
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
                        <a href="./adminDashboard.jsp">HOME</a>
                        <a href="./view_movies.jsp">MOVIES</a>
                        <a href="./booking.jsp">RESERVATION</a>
                        <a href="./visualization.jsp">FEEDBACK</a>
                        <a href="logout">SIGN OUT</a>
                    <%
                        } else {
                    %>
                        <a href="login.jsp">SIGN IN</a>
                        <a href="register.jsp">SIGN UP</a>
                    <%
                        }
                    %>
                </div>

                <h5 class="text-white m-0" style="right: 30px; top: 10px; ">Welcome, <%= username %>!</h5>
            </div>
    </div>
    </body>
</html>
