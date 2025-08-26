<%@page import="dao.UserDao"%>
<%@page import="model.User"%>
<%@page import="model.Booking"%>
<%
    request.setCharacterEncoding("UTF-8");

    UserDao u = new UserDao();

    String bookingParam = request.getParameter("bookingId");
    String status = request.getParameter("status");

    Integer bookingId = null;
    Booking b = null;
    User user = null;
    String successMsg = null;
    String errorMsg = null;

    if (bookingParam != null && !bookingParam.isBlank()) {
        try {
            bookingId = Integer.valueOf(bookingParam);
            b = u.trackbyBookingId(bookingId);
            if (b != null) {
                user = u.getuserbyId(b.getUserId());
            }
        } catch (NumberFormatException e) {
            errorMsg = "Invalid Booking ID format.";
        }
    }
    
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        if (bookingId != null && status != null && !status.isBlank()) {
            try {
                u.updateDeliveryStatus(bookingId, status);
                successMsg = "Updated booking " + bookingId + " to status: " + status;
            } catch (Exception e) {
                errorMsg = "Failed to update status: " + e.getMessage();
            }
        } else if (errorMsg == null) {
            errorMsg = "Missing or invalid bookingId/status.";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delivery Status Update</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-8">

    <div class="max-w-6xl mx-auto bg-white p-6 rounded-lg shadow-lg">
        <h1 class="text-2xl font-bold mb-4 text-blue-600">Delivery Status Update</h1>

        <!-- Search Form -->
        <form action="delivery_status.jsp" method="get" class="mb-6 flex space-x-4">
            <input type="text" name="bookingId" placeholder="Enter Booking ID" 
                   value="<%= (bookingId != null) ? bookingId : "" %>"
                   class="border border-gray-300 rounded px-4 py-2 w-1/2" required>
            <button type="submit" 
                    class="bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded">
                Search
            </button>
        </form>

        <!-- Booking Details Table -->
        <table class="table-auto w-full border-collapse border border-gray-300 mb-6">
            <thead>
                <tr class="bg-gray-200">
                    <th class="border border-gray-300 px-4 py-2">Booking ID</th>
                    <th class="border border-gray-300 px-4 py-2">Sender Name</th>
                    <th class="border border-gray-300 px-4 py-2">Sender Address</th>
                    <th class="border border-gray-300 px-4 py-2">Sender Contact</th>
                    <th class="border border-gray-300 px-4 py-2">Recipient Name</th>
                    <th class="border border-gray-300 px-4 py-2">Recipient Address</th>
                    <th class="border border-gray-300 px-4 py-2">Recipient Mobile</th>
                    <th class="border border-gray-300 px-4 py-2">Pickup Time</th>
                    <th class="border border-gray-300 px-4 py-2">Current Status</th>
                </tr>
            </thead>
            <tbody>
                <% 
                Booking bk = (bookingId != null) ? u.trackbyBookingId(bookingId) : null;
                if (bk != null) {
                %>
                <tr>
                    <td class="border px-4 py-2"><%= bk.getBookingId() %></td>
                    <td class="border px-4 py-2"><%= bk.getSender_name() %></td>
                    <td class="border px-4 py-2"><%= bk.getSender_address() %></td>
                    <td class="border px-4 py-2"><%= bk.getSender_contact() %></td>
                    <td class="border px-4 py-2"><%= bk.getRec_name() %></td>
                    <td class="border px-4 py-2"><%= bk.getRec_address() %></td>
                    <td class="border px-4 py-2"><%= bk.getRec_mobile() %></td>
                    <td class="border px-4 py-2"><%= bk.getPickuptime() %></td>
                    <td class="border px-4 py-2"><%= bk.getTrackingStatus().name() %></td>
                </tr>
                <%
                } else if (bookingParam != null) {
                %>
                <tr>
                    <td colspan="9" class="text-center text-red-600 py-4">No booking found.</td>
                </tr>
                <% 
                } 
                %>
            </tbody>
        </table>

        <!-- Update Status Form -->
        <form action="delivery_status.jsp" method="post" class="flex space-x-4 items-center">
            <input type="hidden" name="bookingId" value="<%= (bookingId != null) ? bookingId : "" %>">

            <label for="status" class="font-semibold">New Status:</label>
            <select id="status" name="status" class="border border-gray-300 rounded px-3 py-2" required>
                <option value="">--Select--</option>
                <option value="Booked">Booked</option>
                <option value="InTransit">InTransit</option>
                <option value="Shipped">Shipped</option>
                <option value="Delivered">Delivered</option>
                <option value="Returned">Returned</option>
            </select>

            <button type="submit" 
                    class="bg-green-500 hover:bg-green-600 text-white px-4 py-2 rounded"
                    <%= (bookingId == null) ? "disabled" : "" %>>
                Update Status
            </button>
        </form>

        <!-- Messages -->
        <div class="mt-4 p-3 bg-green-100 text-green-800 border border-green-300 rounded <%= (successMsg != null) ? "" : "hidden" %>">
            <%= (successMsg != null) ? successMsg : "" %>
        </div>
        <div class="mt-4 p-3 bg-red-100 text-red-800 border border-red-300 rounded <%= (errorMsg != null) ? errorMsg : "" %>">
            <%= (errorMsg != null) ? errorMsg : "" %>
        </div>
    </div>

</body>
</html>
