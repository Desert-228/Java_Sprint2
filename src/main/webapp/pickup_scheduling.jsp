<%@ page import="model.Booking, dao.UserDao" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pickup Scheduling</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-6">

<h1 class="text-2xl font-bold mb-6">Pickup & Drop-off Scheduling</h1>

<%
    String message = "";

    // GET booking if search form submitted
    String bookingIdParam = request.getParameter("bookingId");
    Booking booking = null;
    UserDao userDao = new UserDao();

    if(bookingIdParam != null && !bookingIdParam.isEmpty()) {
        try {
            int bookingId = Integer.parseInt(bookingIdParam);
            booking = userDao.trackbyBookingId(bookingId);
        } catch(NumberFormatException e) {
            message = "Invalid Booking ID format.";
        }
    }

    // POST request: update booking
    if("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("bookingId") != null) {
        int bookingId = Integer.parseInt(request.getParameter("bookingId"));
        String pickupStr = request.getParameter("pickupTime");
        String dropoffStr = request.getParameter("dropoffTime");

        // Convert datetime-local to format "yyyy-MM-dd HH:mm:ss"
        if(pickupStr != null && pickupStr.contains("T")) pickupStr = pickupStr.replace("T", " ") + ":00";
        if(dropoffStr != null && dropoffStr.contains("T")) dropoffStr = dropoffStr.replace("T", " ") + ":00";

        boolean updated = userDao.updatePickupAndDropoff(bookingId, pickupStr, dropoffStr);
        if(updated) {
            message = "Pickup & Drop-off times updated successfully!";
        } else {
            message = "Update failed. Check Booking ID.";
        }

        // Reload booking after update
        booking = userDao.trackbyBookingId(bookingId);
    }
%>

<!-- Search Form -->
<form action="pickup_scheduling.jsp" method="get" class="mb-6 bg-white shadow rounded-lg p-4">
    <label for="bookingId" class="block text-sm font-medium text-gray-700 mb-2">Enter Booking ID</label>
    <input type="number" id="bookingId" name="bookingId"
           class="border border-gray-300 p-2 rounded w-full"
           placeholder="Enter Booking ID" required>
    <button type="submit"
            class="mt-4 bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700">
        Search
    </button>
</form>

<% if(!message.isEmpty()) { %>
    <p class="text-green-600 mb-4"><%= message %></p>
<% } %>

<% if (booking != null) { 
    SimpleDateFormat sdfInput = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm"); // for datetime-local
%>
    <div class="bg-white shadow rounded-lg p-4 mb-6">
        <h2 class="text-lg font-semibold mb-4">Booking Details</h2>
        <p><strong>Booking ID:</strong> <%= booking.getBookingId() %></p>
        <p><strong>Receiver Name:</strong> <%= booking.getRec_name() %></p>
        <p><strong>Status:</strong> <%= booking.getTrackingStatus() != null ? booking.getTrackingStatus().name() : "N/A" %></p>
    </div>

    <!-- Update Form -->
    <form action="pickup_scheduling.jsp" method="post" class="bg-white shadow rounded-lg p-4">
        <input type="hidden" name="bookingId" value="<%= booking.getBookingId() %>">

        <label for="pickupTime" class="block text-sm font-medium text-gray-700 mb-2">Pickup Time</label>
        <input type="datetime-local" id="pickupTime" name="pickupTime"
               class="border border-gray-300 p-2 rounded w-full mb-4"
               value="<%= booking.getPickuptime() != null ? sdfInput.format(booking.getPickuptime()) : "" %>" required>

        <label for="dropoffTime" class="block text-sm font-medium text-gray-700 mb-2">Drop-off Time</label>
        <input type="datetime-local" id="dropoffTime" name="dropoffTime"
               class="border border-gray-300 p-2 rounded w-full mb-4"
               value="<%= booking.getDropofftime() != null ? sdfInput.format(booking.getDropofftime()) : "" %>" required>

        <button type="submit"
                class="bg-green-600 text-white px-4 py-2 rounded hover:bg-green-700">
            Update Schedule
        </button>
    </form>
<% } else if (bookingIdParam != null) { %>
    <p class="text-red-600">No booking found with the given ID.</p>
<% } %>

</body>
</html>
