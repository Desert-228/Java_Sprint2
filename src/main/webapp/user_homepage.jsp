<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.UserDao, model.User" %>

<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("userId") == null) {
        response.sendRedirect("user_login.jsp");
        return;
    }

    String id = (String) sess.getAttribute("userId");
    UserDao u = new UserDao();
    User user = u.getuserbyId(Integer.parseInt(id));
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>User Homepage</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-tr from-blue-100 via-blue-50 to-white font-sans min-h-screen flex flex-col items-center">

    <!-- Full width Navbar -->
    <nav class="bg-[#003b4d] text-white fixed top-0 left-0 w-full z-50 shadow-lg rounded-b-lg">
        <!-- Internal container to constrain content -->
        <div class="max-w-7xl mx-auto px-8 py-4 flex justify-between items-center">
            <div class="flex gap-6 text-lg font-medium">
                <a href="user_homepage.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Home</a>
                <a href="user_booking.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Booking Service</a>
                <a href="user_tracking.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Tracking</a>
                <a href="user_booking_history.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Previous Booking</a>
                <a href="user_contact.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Contact Support</a>
                <a href="user_logout.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Logout</a>
            </div>
            <div class="text-sm font-semibold italic select-none">Welcome, <%= user.getName() %></div>
        </div>
    </nav>

    <!-- Spacer to avoid content behind navbar -->
    <div style="height: 64px;"></div>

    <!-- Content Section -->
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
