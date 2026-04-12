<%@ page session="true" %>
<%@ page import="com.example.utils.EmailUtils" %>
<%
    
    // Get the parameters from the request URL
    String sessionId = request.getParameter("session_id");
    String seatId = request.getParameter("seat_id");
    String userName = request.getParameter("user_name");

     
    String role = (String) session.getAttribute("role");
    String username = (String) session.getAttribute("username");
    String userEmail = (String) session.getAttribute("email");

    if (role == null || !"user".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
    
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Payment Success</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />

    </head>
    <body>
        <div class="d-flex flex-column align-items-center justify-content-center vh-100 bg-white">
            <image style="width: 12%" src="./asset/images/Stripe_Logo,_revised_2016.svg.png"/>
            <h1 class="fw-bold mt-4">Payment Successful.</h1>
            <h4>via Stripe</h4>
            <a href="./movies.html" class="mt-2 bg-transparent border-0">Go Back</a>
        </div>
    </body>
</html>
