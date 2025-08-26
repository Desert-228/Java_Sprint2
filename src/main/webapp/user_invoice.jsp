<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Booking,dao.UserDao,model.User" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    HttpSession s = request.getSession(false);
    Booking booking = (Booking) s.getAttribute("booking");

    UserDao dao = new UserDao();
    User u = null;
    if (booking != null) {
        u = dao.getuserbyId(booking.getUserId());
    }

    String sender_name = (u != null) ? u.getName() : "";
    String sender_address = (u != null) ? u.getAddress() : "";
    String sender_mobile = (u != null) ? u.getMobile() : "";

    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking Invoice</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-8 font-sans">

<div class="max-w-4xl mx-auto bg-white shadow-lg rounded-lg p-6">
    <h1 class="text-2xl font-bold text-gray-800 mb-4">Parcel Booking Invoice</h1>

    <% if (booking != null) { %>
        <div class="border border-gray-300 rounded-lg p-4 mb-6">
            <h2 class="text-xl font-semibold mb-4">Booking Details</h2>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <p><strong>Booking ID:</strong> <%= booking.getBookingId() %></p>
                <p><strong>Sender Name:</strong> <%= sender_name %></p>
                <p><strong>Sender Address:</strong> <%= sender_address %></p>
                <p><strong>Sender Mobile:</strong> <%= sender_mobile %></p>
                <p><strong>Receiver Name:</strong> <%= booking.getRec_name() %></p>
                <p><strong>Receiver Address:</strong> <%= booking.getRec_address() %></p>
                <p><strong>Receiver PIN:</strong> <%= booking.getRec_pin() %></p>
                <p><strong>Receiver Mobile:</strong> <%= booking.getRec_mobile() %></p>
                <p><strong>Parcel Weight (g):</strong> <%= booking.getWeight() %></p>
                <p><strong>Description:</strong> <%= booking.getDescription() %></p>
                <p><strong>Delivery Type:</strong> <%= booking.getDeliverytype() %></p>
                <p><strong>Packing Preference:</strong> <%= booking.getPackingpref() %></p>
                <p><strong>Pickup Time:</strong> <%= sdf.format(booking.getPickuptime()) %></p>
                <p><strong>Dropoff Time:</strong> <%= sdf.format(booking.getDropofftime()) %></p>
                <p><strong>Service Cost:</strong> ₹<%= booking.getServicecost() %></p>
                <p><strong>Payment Time:</strong> <%= sdf.format(booking.getPayment_time()) %></p>
                <p><strong>Status:</strong> <%= booking.getTrackingStatus() %></p>
            </div>
        </div>

        <div class="text-right">
            <button onclick="window.print()" class="bg-green-600 text-white px-4 py-2 rounded hover:bg-green-700">
                Print Invoice
            </button>
        </div>
    <% } else { %>
        <p class="text-red-500">No booking details found.</p>
    <% } %>
</div>

</body>
</html>
