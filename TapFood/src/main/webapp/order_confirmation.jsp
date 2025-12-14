<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Orders" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="java.util.Map" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Confirmation</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
        body { background: #f6f6f6; padding: 20px; font-family: Arial, sans-serif; }
        .container { max-width: 600px; margin: auto; background: white; padding: 20px; border-radius: 10px; }
        .item { display: flex; justify-content: space-between; border-bottom: 1px solid #ddd; padding: 10px 0; }
        .total { text-align: right; font-weight: bold; margin-top: 20px; font-size: 18px; }
        .btn-home { margin-top: 20px; display: inline-block; }
    </style>
</head>
<body>

<div class="container">

    <h2 class="text-center mb-4">Order Confirmation ✅</h2>

    <%
        Orders order = (Orders) session.getAttribute("order");
        Map<Integer, CartItem> items = (Map<Integer, CartItem>) session.getAttribute("orderItems");

        if(order != null && items != null){
    %>

    <p><strong>Order ID:</strong> <%= order.getOrderId() %></p>
    <p><strong>Order Date:</strong> <%= order.getOrderDate() %></p>
    <p><strong>Delivery Address:</strong> <%= order.getAddress() %></p>
    <p><strong>Payment Method:</strong> <%= order.getPaymentMode() %></p>

    <h4>Items Ordered:</h4>
    <div>
        <% for(CartItem item : items.values()){ %>
            <div class="item">
                <span><%= item.getName() %> x <%= item.getQuantity() %></span>
                <span>₹ <%= item.getPrice() * item.getQuantity() %></span>
            </div>
        <% } %>
    </div>

    <div class="total">
        Total Amount: ₹ <%= order.getTotalAmount() %>
    </div>

    <a href="menu.jsp" class="btn btn-primary btn-home">Back to Menu</a>

    <%
        } else {
    %>
        <h3>No order found!</h3>
        <a href="menu.jsp" class="btn btn-primary btn-home">Back to Menu</a>
    <%
        }
    %>

</div>

</body>
</html>

