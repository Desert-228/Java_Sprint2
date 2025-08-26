<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    HttpSession s = request.getSession(false);
    if (s != null) {
        s.invalidate();
    }

    // Prevent browser from caching pages
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // Redirect to login page after logout
    response.sendRedirect("admin_login.jsp");
%>
