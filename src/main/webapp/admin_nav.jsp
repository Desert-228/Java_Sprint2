<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Objects" %>
<script src="https://cdn.tailwindcss.com"></script>
<style>
    .nav-link {
        transition: all 0.2s ease-in-out;
    }
    .nav-link:hover {
        transform: scale(1.05);
        background-color: #4a5568; /* Tailwind's gray-700 */
    }
</style>

<%
    // Get role & username from session
    String userRole = (String) session.getAttribute("userRole");
    String username = (String) session.getAttribute("username");

    // Default for testing
    if (userRole == null) userRole = "Officer";
    if (username == null) username = "admin";
%>

<nav class="bg-gray-800 p-4 shadow-md">
    <div class="container mx-auto flex justify-between items-center">
        <div class="text-white text-2xl font-bold">
            Parcel Management
        </div>

        <ul class="flex space-x-6">
            <% if (Objects.equals(userRole, "Officer")) { %>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="admin_homepage.jsp">Home</a>
                </li>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="admin_tracking.jsp">Tracking</a>
                </li>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="delivery_status.jsp">Delivery Status</a>
                </li>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="pickup_scheduling.jsp">Pickup Scheduling</a>
                </li>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="previousbooking.jsp">Previous Booking</a>
                </li>
            <% } else if (Objects.equals(userRole, "Customer")) { %>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="customer_home.jsp">Home</a>
                </li>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="book_parcel.jsp">Book Parcel</a>
                </li>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="track_parcel.jsp">Track Parcel</a>
                </li>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="my_bookings.jsp">My Bookings</a>
                </li>
            <% } else if (Objects.equals(userRole, "Admin")) { %>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="admin_dashboard.jsp">Dashboard</a>
                </li>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="manage_users.jsp">Manage Users</a>
                </li>
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="system_reports.jsp">System Reports</a>
                </li>
            <% } %>

            <!-- Common logout link -->
            <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                <a href="logout.jsp">Logout</a>
            </li>
        </ul>
        
        <div class="text-white">
            <span class="font-medium">Welcome,</span>
            <span class="font-bold"><%= username %></span>
        </div>
    </div>
</nav>
