<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Restaurant" %>

<!DOCTYPE html>
<html>
<head>
    <title>Restaurant Home</title>

    <!-- Bootstrap -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <!-- Custom CSS -->
    <style>
         body {
    background: linear-gradient(to bottom, #fff9f5, #ffe6e6); /* soft gradient from cream to light pink */
    font-family: 'Poppins', sans-serif;
}
         
      
      
        a {
            text-decoration: none !important;
        }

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

        .search-container {
            flex-grow: 1;
            display: flex;
            justify-content: center;
        }
        .search-box input {
            border-radius: 25px;
            padding: 10px 20px;
            width: 520px;
            border: none;
            outline: none;
        }
        .search-box button {
            border-radius: 20px;
            padding: 8px 18px;
        }

        .welcome-heading {
            font-weight: 700;
            font-size: 48px;
            color: #ff4d4d;
            text-align: center;
            margin: 30px 0 10px 0;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
        }
        .welcome-subtext {
            text-align: center;
            font-size: 18px;
            color: #555;
            margin-bottom: 30px;
            font-weight: 500;
        }

        .slider {
            width: 100%;
            height: 350px;
            overflow: hidden;
            margin: 20px auto;
            border-radius: 10px;
        }
        .slide {
            width: 100%;
            height: 100%;
            background-size: cover;
            background-position: center;
            display: none;
        }
        .slide.active {
            display: block;
        }

       .restaurant-card {
    background: #fff0f0 !important; /* light pinkish background for cards */
    color: #000000 !important;
    border-radius: 15px;
    overflow: hidden;
    transition: .3s;
    box-shadow: 0 4px 15px rgba(0,0,0,0.25);
}

.restaurant-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 30px rgba(0,0,0,0.45);
}
       
        .restaurant-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }
        .restaurant-card h4,
        .restaurant-card p {
            color: #000 !important;
        }

        .rating-badge {
            background: #fff;
            padding: 6px 12px;
            border-radius: 12px;
            display: inline-flex;
            align-items: center;
            font-weight: 600;
            color: #d4a017 !important;
            font-size: 16px;
            border: 1px solid #d4a017;
        }
        .rating-badge i {
            margin-right: 5px;
            color: #d4a017;
        }

        footer {
            background: #1a1a1a;
            padding: 25px;
            color: white;
            text-align: center;
            margin-top: 50px;
        }
        footer a {
            color: #ff4d4d !important;
        }
        footer a:hover {
            color: #ff9999 !important;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark px-4">

    <a class="navbar-brand" href="home">ರೂಚಿBites</a>

    <!-- SEARCH FORM -->
    <div class="search-container">
        <form class="d-flex search-box" action="search" method="get">
            <input type="text" name="keyword" placeholder="Search restaurants or cuisine..." required>
            <button class="btn btn-light ms-2" type="submit">Search</button>
        </form>
    </div>

    <div class="d-flex">
        <a class="nav-link-custom" href="home">Home</a>
        <a class="nav-link-custom" href="Login.jsp">Login</a>
        <a class="nav-link-custom" href="Login.jsp">Logout</a>
    </div>

</nav>

<h1 class="welcome-heading">🙏 Namaste! Welcome to ರೂಚಿBites </h1>
<p class="welcome-subtext">Explore delicious restaurants and cuisines near you</p>

<div class="slider">
    <div class="slide active" style="background-image: url('images/resta3.jpg');"></div>
    <div class="slide" style="background-image: url('images/resta1.jpg.jpg');"></div>
    <div class="slide" style="background-image: url('images/resta2.jpg');"></div>
</div>

<script>
let index = 0;
const slides = document.querySelectorAll(".slide");

setInterval(() => {
    slides[index].classList.remove("active");
    index = (index + 1) % slides.length;
    slides[index].classList.add("active");
}, 4000);
</script>

<div class="container">
    <h2 class="text-center fw-bold mb-4">Restaurants</h2>

    <div class="row">
        <%
            List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");
            if (restaurants != null && !restaurants.isEmpty()) {
                for (Restaurant r : restaurants) {
        %>

        <div class="col-md-4 mb-4">
            <div class="restaurant-card">
                <a href="menu?restaurantId=<%= r.getRestaurantid() %>">
                    <img src="<%= r.getImagePath() %>" alt="<%= r.getName() %>">
                    <div class="p-3">
                        <h4 class="fw-bold"><%= r.getName() %></h4>
                        <p><%= r.getAddress() %></p>
                        <div class="rating-badge">
                            <i>⭐</i> <%= r.getRating() %>
                        </div>
                        <p class="mt-2"><b>Cuisine:</b> <%= r.getCuisineType() %></p>
                        <p><b>ETA:</b> <%= r.getEta() %> mins</p>
                    </div>
                </a>
            </div>
        </div>

        <% } } else { %>
            <p class="text-center text-danger">No restaurants found.</p>
        <% } %>

    </div>
</div>

<footer>
    <div>
        <a href="#">About</a>
        <a href="#">Help</a>
        <a href="#">Support</a>
    </div>
    <p>© 2025 Food Delivery System | Designed Like Zomato ❤️</p>
</footer>

</body>
</html>
