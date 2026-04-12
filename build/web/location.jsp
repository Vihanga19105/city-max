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
        <title>Location</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style>
            body {
             background: linear-gradient(rgba(0, 0, 0, 0.9),rgba(0, 0, 0, 0.9),rgba(0, 0, 0),rgba(0, 0, 0)), url(asset/images/marvel-movie-bg.jpg) no-repeat center fixed;
            background-size: cover;
        }
            .navbar a {
            text-decoration: none;
            color: #fff;
            font-size: 14px;
        }
        </style>
    </head>
    <body class="vh-100">
        <jsp:include page="partials/userNavbar.jsp" />
        <div class="d-flex align-items-center justify-content-center h-100 rounded-2" style="width: 100%"><iframe class="rounded-2" width="50%" height="400" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" src="https://maps.google.com/maps?width=100%25&amp;height=600&amp;hl=en&amp;q=12%20Galle%20Rd,%20Colombo%2000600+(My%20Business%20Name)&amp;t=&amp;z=14&amp;ie=UTF8&amp;iwloc=B&amp;output=embed"><a href="https://www.gps.ie/"></a></iframe></div>
    </body>
</html>
