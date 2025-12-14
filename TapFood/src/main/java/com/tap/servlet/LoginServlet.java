package com.tap.servlet;

import java.io.IOException;
import com.tap.dao.UserDAO;
import com.tap.model.User;
import com.tap.model.daoimpl.UserDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        User user = userDAO.getUserByUsernameAndPassword(username, password);

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("loggedInUser", user);
            session.setAttribute("userid", user.getUserid());
            session.setAttribute("username", user.getUsername());
            session.setAttribute("role", user.getRole());
            userDAO.updateLastLogin(user.getUserid());

            // If login came from checkout
            String checkoutFlag = req.getParameter("checkout");
            if ("true".equals(checkoutFlag)) {
                resp.sendRedirect("checkout"); // Redirect to CheckoutServlet
            } else {
                resp.sendRedirect("Cart.jsp"); // Or home page
            }

        } else {
            req.setAttribute("msg", "Invalid username or password!");
            req.getRequestDispatcher("Login.jsp").forward(req, resp);
        }
    }
}
