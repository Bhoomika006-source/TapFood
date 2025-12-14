<%@ page language="java" contentType="text/html; charset=UTF-8" 
    import="java.util.List, com.tap.model.Menu" %>

<!DOCTYPE html>
<html>
<head>
    <title>Restaurant Menu</title>

    <!-- Bootstrap -->
    <link rel="stylesheet" 
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to bottom, #fff9f5, #ffe6e6);
            font-family: 'Poppins', sans-serif;
        }

        a {
            text-decoration: none !important;
        }

        /* Navbar */
        .navbar {
            background: #ff4d4d;
        }
        .navbar-brand {
            font-size: 26px;
            font-weight: bold;
            color: white !important;
        }
        .nav-link-custom {
            color: white !important;
            font-weight: 500;
            margin-left: 22px;
            font-size: 18px;
        }
        .nav-link-custom:hover {
            color: #ffe6e6 !important;
        }

        /* Menu page styling */
        h2 {
            font-weight: 700;
            margin-bottom: 30px;
            color: #333;
        }

        .menu-card {
            border-radius: 15px;
            overflow: hidden;
            transition: 0.3s;
        }

        .menu-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.25);
        }

        .menu-card img {
            height: 200px;
            width: 100%;
            object-fit: cover;
        }

        .price {
            font-weight: 700;
            font-size: 1.1rem;
            color: #e63946;
        }

        .btn-cart {
            width: 100%;
            background: linear-gradient(90deg, #ff7f50, #ff4500);
            border: none;
            color: white;
            font-weight: 600;
        }

        .btn-cart:hover {
            background: linear-gradient(90deg, #ff4500, #ff7f50);
        }
    </style>

</head>
<body>

<!-- ⭐ NAVBAR WITHOUT SEARCH, LOGIN, LOGOUT ⭐ -->
<nav class="navbar navbar-expand-lg navbar-dark px-4">
    <a class="navbar-brand" href="home">ರೂಚಿBites</a>

    <div class="d-flex ms-auto">
        <a class="nav-link-custom" href="home">Home</a>
    </div>
</nav>

<!-- END NAVBAR -->

<div class="container mt-5">
    <h2 class="text-center">Our Delicious Menu</h2>

    <div class="row g-4">

        <%
            List<Menu> menus = (List<Menu>) request.getAttribute("menus");
            if (menus != null && !menus.isEmpty()) {
                for (Menu m : menus) {
        %>

        <div class="col-md-4 position-relative">
            <div class="card menu-card shadow-sm">

                <img src="<%= m.getImagePath() %>" alt="Food Image">

                <div class="card-body">
                    <h5 class="card-title"><%= m.getName() %></h5>
                    <p class="card-text"><%= m.getDescription() %></p>
                    <p class="price">₹ <%= m.getPrice() %></p>

                    <form action="cart" method="post">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="itemId" value="<%= m.getMenuId() %>">
                        <input type="hidden" name="restaurantId" value="<%= m.getRestaurantId() %>">
                        <input type="hidden" name="quantity" value="1">
                        <button type="submit" class="btn btn-cart">🛒 Add to Cart</button>
                    </form>
                </div>
            </div>
        </div>

        <% } } else { %>
            <p class="text-center text-danger mt-4">No menu available</p>
        <% } %>

    </div>

</div>

</body>
</html>
