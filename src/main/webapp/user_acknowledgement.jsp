<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Acknowledgement</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
</head>
<body class="flex flex-col items-center justify-center h-[100vh] w-[100vw] bg-gray-200">
		<h5 class="text-green-600">Registration success</h5>
		
		<p> UserId: <%= request.getAttribute("userid")%></p>
		
		<p>Email: <%=request.getAttribute("email") %></p>
	
		<p>Mobile: <%=request.getAttribute("mobileNumber") %></p>

</body>
</html>