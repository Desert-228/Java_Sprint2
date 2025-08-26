<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="dao.UserDao, model.User" %>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("userId") == null) {
        response.sendRedirect("user_login.jsp");
        return;
    }
    String userIdStr = (String) sess.getAttribute("userId");
    int userId = Integer.parseInt(userIdStr);
    UserDao userDao = new UserDao();
    User currentUser = userDao.getuserbyId(userId);
    String username = currentUser.getName();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Default Email and Contact</title>
<!-- Tailwind CSS CDN -->
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans p-0 min-h-screen flex flex-col items-center">

  <!-- Full-width Fixed Navbar -->
  <nav class="bg-[#003b4d] text-white px-6 py-4 flex justify-between items-center w-full fixed top-0 left-0 z-50 shadow-md">
    <div class="flex gap-4">
      <a href="user_homepage.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Home</a>
      <a href="user_booking.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Booking Service</a>
      <a href="user_tracking.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Tracking</a>
      <a href="user_booking_history.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Previous Booking</a>
      <a href="user_contact.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Contact Support</a>
      <a href="user_logout.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Logout</a>
    </div>
    <div class="text-sm font-semibold">Welcome, <%= username %></div>
  </nav>

  <!-- Spacer for fixed navbar -->
  <div style="height: 56px;"></div>

  <!-- Main Content -->
  <div class="bg-white p-8 rounded-lg shadow-lg max-w-md w-full mx-auto mt-20">
    <h1 class="text-2xl font-semibold mb-6 text-gray-800">Contact Information</h1>
    <p class="mb-4 text-gray-700"><span class="font-semibold">Email:</span> helpdesk.123@gmail.com</p>
    <p class="text-gray-700"><span class="font-semibold">Contact Number:</span> 18001235647</p>
  </div>

</body>
</html>
