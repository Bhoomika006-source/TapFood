package com.tap.servlet;

import com.tap.dao.OrdersDAO;
import com.tap.dao.OrderItemDAO;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Orders;
import com.tap.model.OrderItem;
import com.tap.model.User;
import com.tap.model.daoimpl.OrdersDAOImpl;
import com.tap.model.daoimpl.OrderItemDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

   

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

        // 1️⃣ Check login
        if (user == null) {
            resp.sendRedirect("Login.jsp");
            return;
        }

        // 2️⃣ Get cart and restaurant ID from session
        Cart cart = (Cart) session.getAttribute("cart");
        Integer restaurantId = (Integer) session.getAttribute("restaurantId");

        if (cart == null || cart.getItems().isEmpty()) {
            resp.sendRedirect("Cart.jsp");
            return;
        }

        // 3️⃣ Get checkout form data
        String address = req.getParameter("address");
        String paymentMethod = req.getParameter("paymentMethod");

        // 4️⃣ Initialize DAO objects
        OrdersDAO ordersDAO = new OrdersDAOImpl();
        OrderItemDAO orderItemDAO = new OrderItemDAOImpl();

        // 5️⃣ Create order object
        Orders order = new Orders();
        order.setUserId(user.getUserid());
        order.setRestaurantId(restaurantId);
        order.setOrderDate(LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        order.setTotalAmount(cart.getTotalAmount());
        order.setStatus("Placed");
        order.setPaymentMode(paymentMethod);
        order.setAddress(address);

        // 6️⃣ Save order and get generated order ID
        int orderId = ordersDAO.addOrder(order);

        // 7️⃣ Save order items
        for (CartItem c : cart.getItems().values()) {
            OrderItem item = new OrderItem();
            item.setOrderId(orderId);
            item.setMenuId(c.getMenuId());
            item.setQuantity(c.getQuantity());
            item.setSubtotal(c.getQuantity() * c.getPrice());
            orderItemDAO.addOrderItem(item);
        }

        // 8️⃣ Clear cart
        session.removeAttribute("cart");

        // 9️⃣ Redirect to thankyou page
        resp.sendRedirect("thankyou.jsp?orderId=" + orderId);
    }
}
