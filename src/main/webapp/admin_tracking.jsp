<%@ page import="model.Booking" %>
<%@ page import="model.TrackingStatus" %>
<%@ page import="dao.UserDao" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Tracking Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-6">

<%
    // 1. Get bookingId from request parameter
    String bookingIdStr = request.getParameter("bookingId");
    Booking booking = null;

    if (bookingIdStr != null && !bookingIdStr.isEmpty()) {
        try {
            int bookingId = Integer.parseInt(bookingIdStr);
            UserDao dao = new UserDao();
            booking = dao.trackbyBookingId(bookingId); // fetch from DB
        } catch (NumberFormatException e) {
            out.println("<div class='text-red-500'>Invalid booking ID</div>");
        }
    }
%>

<%
    if (booking != null) {
%>
    <div class="max-w-4xl mx-auto bg-white shadow-lg rounded-lg p-6">
        <h1 class="text-2xl font-bold mb-4">Tracking Details</h1>
        <table class="min-w-full border border-gray-300 rounded-lg">
            <tbody>
                <tr><th class="border px-4 py-2">Booking ID</th><td class="border px-4 py-2"><%= booking.getBookingId() %></td></tr>
                <tr><th class="border px-4 py-2">Sender Name</th><td class="border px-4 py-2"><%= booking.getSender_name() != null ? booking.getSender_name() : "N/A" %></td></tr>
                <tr><th class="border px-4 py-2">Sender Address</th><td class="border px-4 py-2"><%= booking.getSender_address() != null ? booking.getSender_address() : "N/A" %></td></tr>
                <tr><th class="border px-4 py-2">Sender Contact</th><td class="border px-4 py-2"><%= booking.getSender_contact() != null ? booking.getSender_contact() : "N/A" %></td></tr>
                <tr><th class="border px-4 py-2">Receiver Name</th><td class="border px-4 py-2"><%= booking.getRec_name() != null ? booking.getRec_name() : "N/A" %></td></tr>
                <tr><th class="border px-4 py-2">Receiver Address</th><td class="border px-4 py-2"><%= booking.getRec_address() != null ? booking.getRec_address() : "N/A" %></td></tr>
                <tr><th class="border px-4 py-2">Receiver Mobile</th><td class="border px-4 py-2"><%= booking.getRec_mobile() != null ? booking.getRec_mobile() : "N/A" %></td></tr>
                <tr><th class="border px-4 py-2">Pickup Time</th><td class="border px-4 py-2"><%= booking.getPickuptime() != null ? booking.getPickuptime() : "Pending" %></td></tr>
                <tr><th class="border px-4 py-2">Dropoff Time</th><td class="border px-4 py-2"><%= booking.getDropofftime() != null ? booking.getDropofftime() : "Pending" %></td></tr>
                <tr><th class="border px-4 py-2">Payment Time</th><td class="border px-4 py-2"><%= booking.getPayment_time() != null ? booking.getPayment_time() : "Not Paid" %></td></tr>
                <tr><th class="border px-4 py-2">Delivery Status</th><td class="border px-4 py-2"><%= booking.getTrackingStatus() != null ? booking.getTrackingStatus() : "Unknown" %></td></tr>
            </tbody>
        </table>
    </div>
<%
    } else {
%>
    <div class="text-center mt-10 text-red-500 font-bold">
        No booking found for the provided ID.
    </div>
<%
    }
%>

</body>
</html>
