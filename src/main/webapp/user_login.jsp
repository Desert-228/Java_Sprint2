<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.regex.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Login</title>
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 flex items-center justify-center min-h-screen font-sans">

<div class="bg-white p-8 rounded-lg shadow-lg max-w-md w-full">
    <h2 class="text-3xl font-bold mb-6 text-center text-gray-800">Login Console</h2>
    
    <form method="post" action="user_login.jsp" class="space-y-6">
        <div>
            <label for="userId" class="block mb-2 font-semibold text-gray-700">User ID</label>
            <input type="text" id="userId" name="userId" required min="5" maxlength="20"
                   class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" />
        </div>

        <div>
            <label for="password" class="block mb-2 font-semibold text-gray-700">Password</label>
            <input type="password" id="password" name="password" required maxlength="30"
                   class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" />
        </div>

        <button type="submit" 
                class="w-full bg-[#003b4d] text-white py-3 rounded-md hover:bg-[#005f73] transition">
            Login
        </button>
    </form>
    
    <%@ page import="dao.UserDao,model.LoginUser,jakarta.servlet.http.HttpSession, jakarta.servlet.RequestDispatcher" %>
      
    <%
        String userId = request.getParameter("userId");
        String password = request.getParameter("password");
        
        UserDao u = new UserDao();
        
        if (userId != null && password != null) {
            boolean isValid = true;
            String errorMessage = "";

            if (userId.length() < 5 || userId.length() > 20) {
                isValid = false;
                errorMessage = "User ID must be between 5 and 20 characters.";
            } else if (password.length() > 30) {
                isValid = false;
                errorMessage = "Password cannot exceed 30 characters.";
            } else {
                Pattern upper = Pattern.compile("[A-Z]");
                Pattern lower = Pattern.compile("[a-z]");
                Pattern special = Pattern.compile("[^a-zA-Z0-9]");

                if (!upper.matcher(password).find()) {
                    isValid = false;
                    errorMessage = "Password must contain at least one uppercase letter.";
                } else if (!lower.matcher(password).find()) {
                    isValid = false;
                    errorMessage = "Password must contain at least one lowercase letter.";
                } else if (!special.matcher(password).find()) {
                    isValid = false;
                    errorMessage = "Password must contain at least one special character.";
                }
            }

            if (!isValid) {
    %>
                <div class="mt-4 text-red-600 font-semibold"><%= errorMessage %></div>
    <%
            } else {
                HttpSession s = request.getSession();  
                s.setAttribute("userId", userId);
                session.setMaxInactiveInterval(300);

                RequestDispatcher rd = request.getRequestDispatcher("user_homepage.jsp");
                rd.forward(request, response);
            }
        }
    %>
</div>

</body>
</html>
