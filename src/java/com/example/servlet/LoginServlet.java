package com.example.servlet;

import com.example.utils.DBConnection;
import com.example.utils.EmailUtils;
import org.mindrot.jbcrypt.BCrypt;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection conn = DBConnection.getConnection()) {
            String query = "SELECT * FROM users WHERE email = ?";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                String storedHashedPassword = rs.getString("password");
                if (BCrypt.checkpw(password, storedHashedPassword)) {
                    String role = rs.getString("role");
                    HttpSession session = request.getSession();
                    session.setAttribute("role", role); 
                    session.setAttribute("email", email);
                    session.setAttribute("username", rs.getString("username"));

                    // Send success email
                    String subject = "Login Successful";
                    String messageBody = String.format("Hello %s,\n\nYour login was successful. Welcome to our CityMax Movie platform!", rs.getString("username"));
                    boolean emailSent = EmailUtils.sendEmail(email, subject, messageBody);
                    if (!emailSent) {
                        session.setAttribute("loginError", "Login successful, but email failed to send.");
                    }

                    // Respond with the role to handle redirection on the client side
                    if ("admin".equals(role)) {
                        response.getWriter().write("admin");
                    } else {
                        response.getWriter().write("user");
                    }
                } else {
                    response.getWriter().write("invalid");
                }
            } else {
                response.getWriter().write("invalid");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().write("error");
        }
    }
}
