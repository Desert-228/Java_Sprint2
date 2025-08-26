<%@page import="dao.UserDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Booking" %>
<%@ page import="model.User" %>
<%@ page import="java.text.SimpleDateFormat" %>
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

    List<Booking> bookingList = userDao.getUserBooking(userId);

    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking History</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-blue-50 font-sans p-0 min-h-screen flex flex-col items-center">

    <!-- Navbar -->
    <nav class="bg-[#003b4d] text-white px-6 py-4 flex justify-between items-center w-full fixed top-0 left-0 z-50 shadow-md">
        <div class="flex gap-4">
            <a href="user_homepage.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Home</a>
            <a href="user_booking.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Booking Service</a>
            <a href="user_tracking.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Tracking</a>
            <a href="user_booking_history.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Previous Booking</a>
            <a href="user_contact.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Contact Support</a>
            <a href="user_logout.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded">Logout</a>
        </div>
        <div class="text-sm font-semibold">
            Welcome, <%= currentUser.getName() %>
        </div>
    </nav>

    <!-- Spacer for fixed navbar -->
    <div style="height: 56px;"></div>

    <!-- Main content -->
    <div class="bg-white rounded-2xl shadow-lg p-8 w-full max-w-7xl mx-auto mb-12">
        <h2 class="text-2xl font-bold text-center text-cyan-900 mb-6">Booking History</h2>

        <table class="min-w-full border border-gray-300 rounded-lg overflow-hidden">
            <thead class="bg-cyan-900 text-white">
                <tr>
                    <th class="py-3 px-4 border-b border-gray-300">Booking ID</th>
                    <th class="py-3 px-4 border-b border-gray-300">Sender Name</th>
                    <th class="py-3 px-4 border-b border-gray-300">Sender Address</th>
                    <th class="py-3 px-4 border-b border-gray-300">Receiver Name</th>
                    <th class="py-3 px-4 border-b border-gray-300">Receiver Address</th>
                    <th class="py-3 px-4 border-b border-gray-300">Booking Date</th>
                    <th class="py-3 px-4 border-b border-gray-300">Amount</th>
                    <th class="py-3 px-4 border-b border-gray-300">Status</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-gray-200">
            <%
                if (bookingList != null && !bookingList.isEmpty()) {
                    for (Booking b : bookingList) {
                        User senderUser = userDao.getuserbyId(b.getUserId());
            %>
                        <tr class="hover:bg-gray-100">
                            <td class="py-3 px-4"><%= b.getBookingId() %></td>
                            <td class="py-3 px-4"><%= senderUser != null ? senderUser.getName() : "" %></td>
                            <td class="py-3 px-4"><%= senderUser != null ? senderUser.getAddress() : "" %></td>
                            <td class="py-3 px-4"><%= b.getRec_name() %></td>
                            <td class="py-3 px-4">
                                <%= b.getRec_address() != null 
                                    ? b.getRec_address().replaceAll("\n", "<br/>") 
                                    : "" %>
                            </td>
                            <td class="py-3 px-4">
                                <%= b.getPickuptime() != null ? sdf.format(b.getPickuptime()) : "" %>
                            </td>
                            <td class="py-3 px-4"><%= b.getServicecost() %></td>
                            <td class="py-3 px-4 font-semibold">
                                <span class="px-3 py-1 rounded-full 
                                    <%= b.getTrackingStatus().name().equalsIgnoreCase("Delivered") ? "bg-green-200 text-green-800" :
                                        b.getTrackingStatus().name().equalsIgnoreCase("InTransit") ? "bg-yellow-200 text-yellow-800" :
                                        "bg-gray-200 text-gray-800" %>">
                                    <%= b.getTrackingStatus().name() %>
                                </span>
                            </td>
                        </tr>
            <%
                    }
                } else {
            %>
                    <tr>
                        <td colspan="8" class="py-4 text-center text-red-500 font-medium">
                            No booking history found.
                        </td>
                    </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>

</body>
</html>
