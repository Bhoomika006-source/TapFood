package com.tap.model.daoimpl;

import com.tap.model.Restaurant;
import com.tap.utility.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RestaurantDAOImpl {

    private static final String INSERT_QUERY =
            "INSERT INTO restaurant(name, address, phone, rating, cuisineType, isActive, eta, adminUserId, imagePath) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String GET_QUERY =
            "SELECT * FROM restaurant WHERE restaurantid = ?";

    private static final String UPDATE_QUERY =
            "UPDATE restaurant SET name=?, address=?, phone=?, rating=?, cuisineType=?, isActive=?, eta=?, adminUserId=?, imagePath=? " +
            "WHERE restaurantid=?";

    private static final String DELETE_QUERY =
            "DELETE FROM restaurant WHERE restaurantid = ?";

    private static final String GET_ALL_QUERY =
            "SELECT * FROM restaurant";

    private static final String GET_ACTIVE_QUERY =
            "SELECT * FROM restaurant WHERE isActive = 1";

    private static final String SEARCH_QUERY =
            "SELECT * FROM restaurant WHERE isActive = 1 AND (name LIKE ? OR cuisineType LIKE ?)";

    // --------------- CRUD METHODS ----------------

    public void addRestaurant(Restaurant restaurant) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_QUERY)) {

            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getAddress());
            ps.setString(3, restaurant.getPhone());
            ps.setDouble(4, restaurant.getRating());
            ps.setString(5, restaurant.getCuisineType());
            ps.setBoolean(6, restaurant.getIsActive());
            ps.setInt(7, restaurant.getEta());
            ps.setInt(8, restaurant.getAdminUserId());
            ps.setString(9, restaurant.getImagePath());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public Restaurant getRestaurant(int restaurantId) {
        Restaurant restaurant = null;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_QUERY)) {

            ps.setInt(1, restaurantId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                restaurant = extractRestaurant(rs);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return restaurant;
    }

    public void updateRestaurant(Restaurant restaurant) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_QUERY)) {

            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getAddress());
            ps.setString(3, restaurant.getPhone());
            ps.setDouble(4, restaurant.getRating());
            ps.setString(5, restaurant.getCuisineType());
            ps.setBoolean(6, restaurant.getIsActive());
            ps.setInt(7, restaurant.getEta());
            ps.setInt(8, restaurant.getAdminUserId());
            ps.setString(9, restaurant.getImagePath());
            ps.setInt(10, restaurant.getRestaurantid());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteRestaurant(int restaurantId) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_QUERY)) {

            ps.setInt(1, restaurantId);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Restaurant> getAllRestaurants() {
        List<Restaurant> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(GET_ALL_QUERY)) {

            while (rs.next()) {
                list.add(extractRestaurant(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Restaurant> getActiveRestaurants() {
        List<Restaurant> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_ACTIVE_QUERY);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(extractRestaurant(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Restaurant> searchRestaurants(String keyword) {
        List<Restaurant> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SEARCH_QUERY)) {

            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(extractRestaurant(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // ----------------- HELPER METHOD -----------------
    private Restaurant extractRestaurant(ResultSet rs) throws SQLException {
        return new Restaurant(
                rs.getInt("restaurantid"),
                rs.getString("name"),
                rs.getString("address"),
                rs.getString("phone"),
                rs.getDouble("rating"),
                rs.getString("cuisineType"),
                rs.getBoolean("isActive"),
                rs.getInt("eta"),
                rs.getInt("adminUserId"),
                rs.getString("imagePath")
        );
    }
}
