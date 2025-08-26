<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.UserDao, model.User" %>
<%
    String username = "Guest";
    if (session != null && session.getAttribute("userId") != null) {
        String userId = (String) session.getAttribute("userId");
        UserDao userDao = new UserDao();
        User userObj = userDao.getuserbyId(Integer.parseInt(userId));
        if (userObj != null) {
            username = userObj.getName();
        }
    }
%>
<nav class="bg-[#003b4d] text-white px-6 py-4 flex justify-between items-center">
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
