<%@ page import="java.sql.Timestamp, java.text.SimpleDateFormat" %>
<%@ page import="dao.UserDao, model.User, model.Booking, model.TrackingStatus" %>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("userId") == null) {
        response.sendRedirect("user_login.jsp");
        return;
    }

    String userIdStr = (String) sess.getAttribute("userId");
    UserDao userDao = new UserDao();
    User userObj = userDao.getuserbyId(Integer.parseInt(userIdStr));

    // Booking logic after form submit
    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("rec_name") != null) {
        int booking_id = (int)(Math.random()*900000)+100000;

        String sender_name = userObj.getName();
        String sender_address = userObj.getAddress();
        String sender_mobile = userObj.getMobile();

        String rec_name = request.getParameter("rec_name");
        String rec_address = request.getParameter("rec_address");
        String rec_pin = request.getParameter("rec_pin");
        String rec_mobile = request.getParameter("rec_mobile");

        double weight = Double.parseDouble(request.getParameter("weight"));
        String desc = request.getParameter("description");
        String delivery_type = request.getParameter("delivery_type");
        String packing_pref = request.getParameter("packing_pref");

        String pickupStr = request.getParameter("pickup_time");
        String dropoffStr = request.getParameter("dropoff_time");

        Timestamp pickup = Timestamp.valueOf(pickupStr.replace("T", " ") + ":00");
        Timestamp dropoff = Timestamp.valueOf(dropoffStr.replace("T", " ") + ":00");

        double packingCost = packing_pref.equals("Self Pack") ? 0.0 : 100.0;
        double deliveryCost = delivery_type.equals("Standard") ? 30.0 : 50.0;
        double total = userDao.costCalculation() + packingCost + deliveryCost;
        Timestamp paymentTime = new Timestamp(System.currentTimeMillis());
        TrackingStatus ts = TrackingStatus.Booked;

        Booking booking = new Booking(
            booking_id, Integer.parseInt(userIdStr),
            sender_name, sender_address, sender_mobile,
            rec_name, rec_address, rec_pin, rec_mobile,
            weight, desc, delivery_type, packing_pref,
            pickup, dropoff, total, paymentTime, ts
        );

        sess.setAttribute("booking", booking);
        userDao.userBooking(booking);
        response.sendRedirect("user_invoice.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking Service</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-6">

<div class="max-w-4xl mx-auto bg-white shadow-md rounded-lg p-8">
    <h1 class="text-2xl font-bold mb-6">Parcel Booking</h1>

    <form action="user_booking.jsp" method="post" class="space-y-4">
        <h2 class="text-xl font-semibold">Recipient Details</h2>
        <input type="text" name="rec_name" placeholder="Recipient Name" required class="border p-2 w-full">
        <input type="text" name="rec_address" placeholder="Recipient Address" required class="border p-2 w-full">
        <input type="text" name="rec_pin" placeholder="Recipient PIN" required class="border p-2 w-full">
        <input type="text" name="rec_mobile" placeholder="Recipient Mobile" required class="border p-2 w-full">

        <h2 class="text-xl font-semibold">Parcel Info</h2>
        <input type="number" name="weight" placeholder="Weight (grams)" required class="border p-2 w-full">
        <input type="text" name="description" placeholder="Contents Description" required class="border p-2 w-full">
        <select name="delivery_type" required class="border p-2 w-full">
            <option value="">Delivery Type</option>
            <option value="Standard">Standard</option>
            <option value="Express">Express</option>
        </select>
        <select name="packing_pref" required class="border p-2 w-full">
            <option value="">Packing Preference</option>
            <option value="Self Pack">Self Pack</option>
            <option value="Need Packing Service">Need Packing Service</option>
        </select>

        <input type="datetime-local" name="pickup_time" required class="border p-2 w-full">
        <input type="datetime-local" name="dropoff_time" required class="border p-2 w-full">

        <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700">
            Book Parcel
        </button>
    </form>
</div>

</body>
</html>
