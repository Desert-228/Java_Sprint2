<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.UserDao,model.Booking,model.User,java.text.SimpleDateFormat" %>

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

    String bookingIdParam = request.getParameter("bookingId");
    Booking booking = null;

    if (bookingIdParam != null && !bookingIdParam.trim().isEmpty()) {
        try {
            int bookingId = Integer.parseInt(bookingIdParam);
            booking = userDao.trackbyBookingId(bookingId);
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }
    }

    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Tracking</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        .nav-link {
            transition: all 0.2s ease-in-out;
        }
        .nav-link:hover {
            transform: scale(1.05);
            background-color: #4a5568;
        }
    </style>
</head>
<body>

<nav class="bg-[#003b4d] text-white fixed top-0 left-0 w-full z-50 shadow-lg rounded-b-lg">
    <div class="max-w-7xl mx-auto px-8 py-4 flex justify-between items-center">
        <div class="flex gap-6 text-lg font-medium">
            <a href="user_homepage.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Home</a>
            <a href="user_booking.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Booking Service</a>
            <a href="user_tracking.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Tracking</a>
            <a href="user_booking_history.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Previous Booking</a>
            <a href="user_contact.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Contact Support</a>
            <a href="user_logout.jsp" class="hover:bg-[#005f73] px-4 py-2 rounded transition duration-300">Logout</a>
        </div>
        <div class="text-sm font-semibold italic select-none">
            Welcome, <%= currentUser != null ? currentUser.getName() : "" %>
        </div>
    </div>
</nav>

<div style="height: 56px;"></div>

<main class="flex-grow w-full max-w-6xl px-6">
    <h1 class="text-3xl font-bold mb-6 text-gray-800 mt-6">Track Your Parcel</h1>

    <form action="user_tracking.jsp" method="post" class="bg-white p-6 rounded-lg shadow-lg max-w-md mx-auto mb-10">
        <label for="bookingId" class="block text-sm font-medium text-gray-700 mb-2">
            Enter Booking ID:
        </label>
        <input type="text" name="bookingId" id="bookingId" required
               class="block w-full px-4 py-2 border rounded-lg focus:ring-2 focus:ring-blue-500 focus:outline-none mb-4"
               value="<%= bookingIdParam != null ? bookingIdParam : "" %>">

        <button type="submit"
                class="w-full bg-blue-600 text-white py-2 px-4 rounded-lg hover:bg-blue-700 transition">
            Track Parcel
        </button>
    </form>

    <div class="overflow-x-auto">
        <table class="min-w-full border-collapse bg-white shadow-lg rounded-lg overflow-hidden">
            <thead class="bg-gray-200 text-gray-700">
                <tr>
                    <th class="py-3 px-4 text-left">Booking ID</th>
                    <th class="py-3 px-4 text-left">Sender Name</th>
                    <th class="py-3 px-4 text-left">Sender Address</th>
                    <th class="py-3 px-4 text-left">Sender Mobile</th>
                    <th class="py-3 px-4 text-left">Receiver Name</th>
                    <th class="py-3 px-4 text-left">Receiver Address</th>
                    <th class="py-3 px-4 text-left">Receiver Mobile</th>
                    <th class="py-3 px-4 text-left">Pickup Time</th>
                    <th class="py-3 px-4 text-left">Dropoff Time</th>
                    <th class="py-3 px-4 text-left">Payment Time</th>
                    <th class="py-3 px-4 text-left">Status</th>
                </tr>
            </thead>
            <tbody>
            <% if (booking != null) { %>
                <tr>
                    <td><%= booking.getBookingId() %></td>
                    <td><%= booking.getSender_name() %></td>
                    <td><%= booking.getSender_address() %></td>
                    <td><%= booking.getSender_contact() %></td>
                    <td><%= booking.getRec_name() %></td>
                    <td><%= booking.getRec_address() %></td>
                    <td><%= booking.getRec_mobile() %></td>
                    <td><%= booking.getPickuptime() != null ? sdf.format(booking.getPickuptime()) : "" %></td>
                    <td><%= booking.getDropofftime() != null ? sdf.format(booking.getDropofftime()) : "" %></td>
                    <td><%= booking.getPayment_time() != null ? sdf.format(booking.getPayment_time()) : "" %></td>
                    <td><%= booking.getTrackingStatus() != null ? booking.getTrackingStatus().name() : "" %></td>
                </tr>
            <% } else if (bookingIdParam != null) { %>
                <tr>
                    <td colspan="11" class="text-center text-red-500">No booking found for this ID.</td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</main>

</body>
</html>
