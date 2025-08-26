<%@page import="model.Admin"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String error = request.getParameter("error");
    String message = null;

    // Process login only if POST
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        Admin admin = new Admin(username, password);

        if (admin.isValid()) {
            session.setAttribute("adminUser", username);
            response.sendRedirect("admin_homepage.jsp");
            return; 
        } else {
            message = "Invalid username or password";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Admin Login</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f5f7fa; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .login-box { background: white; padding: 2rem; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); width: 320px; }
        input { width: 100%; padding: 10px; margin-bottom: 1rem; border-radius: 4px; border: 1px solid #ccc; }
        button { width: 100%; padding: 10px; background-color: #0077cc; border: none; border-radius: 4px; color: white; font-weight: bold; cursor: pointer; }
        button:hover { background-color: #005fa3; }
        .error { color: red; margin-bottom: 1rem; }
    </style>
</head>
<body>

<div class="login-box">
    <h2>Admin Login</h2>

    <% if (error != null) { %>
        <p class="error"><%= error %></p>
    <% } else if (message != null) { %>
        <p class="error"><%= message %></p>
    <% } %>

    <form method="post" action="admin_login.jsp">
        <input type="text" name="username" placeholder="Username" value="<%= request.getParameter("username") != null ? request.getParameter("username") : "" %>" required autofocus />
        <input type="password" name="password" placeholder="Password" required />
        <button type="submit">Login</button>
    </form>
</div>

</body>
</html>
