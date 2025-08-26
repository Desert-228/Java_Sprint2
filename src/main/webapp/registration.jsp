<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-cadetblue min-h-screen flex items-center justify-center">

    <div class="bg-white max-w-lg w-full rounded-xl shadow-lg p-8">
        <h2 class="text-2xl font-bold text-center text-teal-900 mb-6">Customer Registration</h2>
        <form action="registration.jsp" method="post" class="space-y-4">

            <div>
                <label for="customerName" class="block font-semibold text-gray-700">Customer Name</label>
                <input type="text" id="customerName" name="customerName" maxlength="50" required
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-teal-500 focus:outline-none">
            </div>

            <div>
                <label for="email" class="block font-semibold text-gray-700">Email</label>
                <input type="email" id="email" name="email" required
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-teal-500 focus:outline-none">
            </div>

            <div>
                <label for="mobile" class="block font-semibold text-gray-700">Mobile Number</label>
                <div class="flex gap-2">
                    <select name="countryCode" id="countryCode" required
                            class="border border-gray-300 rounded-lg px-3 py-2 focus:ring-2 focus:ring-teal-500 focus:outline-none">
                        <option value="">Select Code</option>
                        <option value="+1">+1 (USA)</option>
                        <option value="+91">+91 (India)</option>
                        <option value="+44">+44 (UK)</option>
                    </select>
                    <input type="text" id="mobileNumber" name="mobileNumber" pattern="\d{10}" maxlength="10" placeholder="10-digit number" required
                           class="flex-1 border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-teal-500 focus:outline-none">
                </div>
            </div>

            <div>
                <label for="address" class="block font-semibold text-gray-700">Address</label>
                <textarea id="address" name="address" rows="3" placeholder="Full Address with ZIP and Parcel Code" required
                          class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-teal-500 focus:outline-none"></textarea>
            </div>

            <div>
                <label for="userId" class="block font-semibold text-gray-700">User ID</label>
                <input type="text" id="userId" name="userId" min="5" maxlength="20" required
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-teal-500 focus:outline-none">
            </div>

            <div>
                <label for="password" class="block font-semibold text-gray-700">Password</label>
                <input type="password" id="password" name="password" maxlength="30" required
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-teal-500 focus:outline-none">
            </div>

            <div>
                <label for="confirmPassword" class="block font-semibold text-gray-700">Confirm Password</label>
                <input type="password" id="confirmPassword" name="confirmPassword" maxlength="30" required
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-teal-500 focus:outline-none">
            </div>

            <div>
                <label for="preferences" class="block font-semibold text-gray-700">Preferences</label>
                <textarea id="preferences" name="preferences" rows="2" placeholder="Mail delivery, notifications, etc."
                          class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-teal-500 focus:outline-none"></textarea>
            </div>

            <button type="submit"
                    class="w-full bg-teal-900 text-white py-3 rounded-lg font-semibold hover:bg-teal-700 transition duration-300">
                Register
            </button>
        </form>
    </div>

<%@ page import="dao.UserDao,java.util.List,java.util.ArrayList,model.User" %>
<%
    String userIdParam = request.getParameter("userId");

    if (userIdParam != null && !userIdParam.trim().isEmpty()) {
        try {
            int userid = Integer.parseInt(userIdParam);
            String name = request.getParameter("customerName");
            String email = request.getParameter("email");
            String code = request.getParameter("countryCode");
            String mobile = request.getParameter("mobileNumber");
            String address = request.getParameter("address");
            String password = request.getParameter("password");
            String preferences = request.getParameter("preferences");
            String role = "USER";

            UserDao user = new UserDao();
            User u = new User(name, email, code, mobile, address, userid, password, preferences, role);
            user.registerUser(u);

            request.setAttribute("userid", userid);
            request.setAttribute("email", email);
            request.setAttribute("mobileNumber", mobile);

            RequestDispatcher rd = request.getRequestDispatcher("user_acknowledgement.jsp");
            rd.forward(request, response);

            out.println("<p class='text-green-600 text-center mt-4'>User registered successfully!</p>");
        } catch (NumberFormatException e) {
            out.println("<p class='text-red-600'>Invalid User ID format.</p>");
        } catch (Exception e) {
            out.println("<p class='text-red-600'>Error: " + e.getMessage() + "</p>");
        }
    }
%>

</body>
</html>
