package com.tap.servlet;

import com.tap.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data
        String name = request.getParameter("name");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String role = "customer"; // default role

        // Current timestamp
        Timestamp createdDate = new Timestamp(System.currentTimeMillis());
        Timestamp lastLoginDate = createdDate;

        // SQL insert query
        String sql = "INSERT INTO user (name, username, password, email, phone, address, role, createdDate, lastLoginDate) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, username);
            ps.setString(3, password);
            ps.setString(4, email);
            ps.setString(5, phone);
            ps.setString(6, address);
            ps.setString(7, role);
            ps.setTimestamp(8, createdDate);
            ps.setTimestamp(9, lastLoginDate);

            ps.executeUpdate();

            // Registration successful → redirect to login page with success message
            response.sendRedirect("Login.jsp?msg=Registration+successful");

        } catch (SQLException e) {
            e.printStackTrace();
            // If error occurs, show register page again with error message
            request.setAttribute("msg", "Registration failed: " + e.getMessage());
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect GET requests to register page
        response.sendRedirect("register.jsp");
    }
}
