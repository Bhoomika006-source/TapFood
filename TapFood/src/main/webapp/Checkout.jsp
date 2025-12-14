<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User" %>
<%
    User user = (User) session.getAttribute("loggedInUser");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout Page</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        body {
              background-image: url('https://images.pexels.com/photos/1640774/pexels-photo-1640774.jpeg'); 
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            margin: 0;
            padding: 0;
        }

        /* White transparent form box for better visibility */
        .checkout-box {
            background: rgba(255, 255, 255, 0.9);
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.3);
        }
       
    </style>
</head>

<body>

<div class="container mt-5">
    <h2 class="text-center mb-4 text-white fw-bold">Checkout</h2>

    <form 
        action="<%= (user != null) ? request.getContextPath() + "/checkout" : request.getContextPath() + "/Login.jsp" %>" 
        method="post" 
        class="checkout-box">

        <div class="mb-3">
            <label class="form-label">Delivery Address</label>
            <textarea name="address" class="form-control" rows="3" required></textarea>
        </div>

        <div class="mb-3">
            <label class="form-label">Payment Method</label>
            <select name="paymentMethod" class="form-select" required>
                <option value="" disabled selected>Select Payment Method</option>
                <option value="Cash on Delivery">Cash on Delivery</option>
                <option value="UPI">UPI</option>
                <option value="Card Payment">Card Payment</option>
            </select>
        </div>

        <button type="submit" class="btn btn-success w-100">Place Order</button>

    </form>
</div>

</body>
</html>
