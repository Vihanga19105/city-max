<%-- 
    Document   : reservation
    Created on : Dec 10, 2024, 3:14:42 AM
    Author     : ayesh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Online Reservation</title>
</head>
<body>
    <h1>Online Reservation</h1>
    <form action="ReserveServlet" method="POST">
        <label for="movie">Select Movie:</label>
        <select name="movie" id="movie">
            <option value="1">Movie 1</option>
            <option value="2">Movie 2</option>
        </select>
        <br><br>
        <label for="show">Select Show:</label>
        <select name="show" id="show">
            <option value="1">Show 1</option>
            <option value="2">Show 2</option>
        </select>
        <br><br>
        <label for="seat">Select Seat:</label>
        <select name="seat" id="seat">
            <option value="A1">A1</option>
            <option value="A2">A2</option>
        </select>
        <br><br>
        <input type="text" name="userName" placeholder="Enter your name" required>
        <br><br>
        <button type="submit">Reserve</button>
    </form>
</body>
</html>

