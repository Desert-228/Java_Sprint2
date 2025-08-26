<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Officer Nav Bar</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        /* Optional custom styles if needed, though Tailwind covers most cases */
        .nav-link {
            transition: all 0.2s ease-in-out;
        }
        .nav-link:hover {
            transform: scale(1.05);
            background-color: #4a5568; /* Tailwind's gray-700 */
        }
    </style>
</head>
<body>

<%
    // Assume userRole is set after a successful login.
    // For this example, we'll hardcode it to 'Officer'.
    String userRole = "Officer";
    String username = "admin"; 
%>

<nav class="bg-gray-800 p-4 shadow-md">
    <div class="container mx-auto flex justify-between items-center">
        <div class="text-white text-2xl font-bold">
            Parcel Management
        </div>

        <ul class="flex space-x-6">
            <% if ("Officer".equals(userRole)) { %>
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
                <li class="nav-link text-white text-lg font-medium p-2 rounded-md hover:bg-gray-700">
                    <a href="admin_logout.jsp">Logout</a>
                </li>
            <% } %>
        </ul>
        
        <div class="text-white">
            <span class="font-medium">Welcome,</span>
            <span class="font-bold"><%= username %></span>
        </div>
    </div>
</nav>

<main class="w-full max-w-4xl mx-auto bg-white bg-opacity-90 rounded-xl shadow-lg mt-12 p-10 text-gray-800">
        <h2 class="text-4xl font-extrabold mb-6 border-b-4 border-blue-400 inline-block pb-2">Parcel Management</h2>
        <p class="text-lg leading-relaxed text-justify tracking-wide">
            Parcel management plays a crucial role in ensuring the smooth handling of incoming and outgoing packages across various environments, including residential, commercial, and industrial settings. It involves receiving, logging, tracking, storing, and delivering parcels securely and efficiently. With the rise of e-commerce and remote work, the volume of deliveries has increased significantly, making organized parcel management more important than ever. Digital systems and smart lockers have replaced manual tracking methods, offering real-time updates and improved accountability. These technologies minimize the risk of lost or stolen packages while enhancing the user experience. Proper notification systems ensure recipients are promptly informed of deliveries. In corporate settings, internal parcel routing helps streamline operations. Residential complexes benefit from reduced front desk congestion and improved tenant satisfaction. Ultimately, a well-designed parcel management system boosts efficiency, security, and transparency.
        </p>
    </main>
    
    <footer class="w-full max-w-7xl mx-auto mt-16 mb-10 text-center text-gray-500 text-sm select-none">
        &copy; 2025 Parcel Management System. All rights reserved.
    </footer>

</body>
</html>