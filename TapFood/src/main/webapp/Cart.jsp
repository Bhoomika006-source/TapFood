<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="com.tap.model.User" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Cart</title>

    <style>
        body {
            font-family: Arial;

            /* ⭐ LIGHT-COLOR BACKGROUND IMAGE */
              background-image: url('https://images.pexels.com/photos/1640774/pexels-photo-1640774.jpeg'); 
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            height: 100vh;
            margin: 0;
            padding: 40px 0;
        }

        .container {
            width: 55%;
            margin: auto;
            background: rgba(255, 255, 255, 0.92); /* semi-transparent card */
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.35);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            font-weight: bold;
        }

        .item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #ddd;
            padding: 15px 0;
        }

        .qty-box {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .qty-box button {
            padding: 6px 12px;
            font-size: 16px;
            border: none;
            background: #eee;
            cursor: pointer;
            border-radius: 5px;
        }

        .qty-box button:hover {
            background: #ccc;
        }

        .btn-bottom {
            display: flex;
            justify-content: space-between;
            margin-top: 25px;
        }

        .btn-add {
            background: #007bff;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 6px;
            font-size: 15px;
        }

        .btn-checkout {
            background: #28a745;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 6px;
            font-size: 15px;
        }

        .total {
            text-align: right;
            font-weight: bold;
            font-size: 20px;
            margin-top: 20px;
        }
    </style>
</head>
<body>

<div class="container">

    <h2>Your Cart</h2>

    <%
        Cart cart = (Cart) session.getAttribute("cart");
        User loggedUser = (User) session.getAttribute("loggedInUser");

        if (cart == null || cart.getItems().isEmpty()) {
    %>
        <h3>Your cart is empty 🛒</h3>

    <% } else {
            Map<Integer, CartItem> items = cart.getItems();
            int restaurantId = (Integer) session.getAttribute("restaurantId");
        %>

        <% for (CartItem item : items.values()) { %>
        <div class="item">
            <div class="details">
                <strong><%= item.getName() %></strong><br>
                ₹ <%= item.getPrice() %>
            </div>

            <div class="qty-box">

                <!-- MINUS -->
                <form action="cart" method="post" style="display:inline;">
                    <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
                    <input type="hidden" name="itemId" value="<%= item.getMenuId() %>">
                    <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>">
                    <input type="hidden" name="action" value="update">
                    <button type="submit" <% if(item.getQuantity() == 1) { %> disabled <% } %>>-</button>
                </form>

                <strong><%= item.getQuantity() %></strong>

                <!-- PLUS -->
                <form action="cart" method="post" style="display:inline;">
                    <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
                    <input type="hidden" name="itemId" value="<%= item.getMenuId() %>">
                    <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>">
                    <input type="hidden" name="action" value="update">
                    <button type="submit">+</button>
                </form>

                <!-- REMOVE -->
                <form action="cart" method="post" style="display:inline;">
                    <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
                    <input type="hidden" name="itemId" value="<%= item.getMenuId() %>">
                    <input type="hidden" name="action" value="remove">
                    <button type="submit" style="background:red; color:white;">Remove</button>
                </form>

            </div>
        </div>
        <% } %>

        <div class="total">Total: ₹ <%= cart.getTotalAmount() %></div>

        <div class="btn-bottom">
            <a href="menu?restaurantId=<%= restaurantId %>" class="btn-add">➕ Add More Items</a>

            <% if (loggedUser == null) { %>
                <form action="Login.jsp" method="get">
                    <button type="submit" class="btn-checkout">✔ Login to Checkout</button>
                </form>
            <% } else { %>
                <a href="Checkout.jsp" class="btn-checkout">✔ Proceed to Checkout</a>
            <% } %>
        </div>

    <% } %>

</div>

</body>
</html>
