<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>
<head>
<title>Student Login | LearnHub</title>

<style>

body{
font-family: Arial;
background: linear-gradient(135deg,#43e97b,#38f9d7);
display:flex;
justify-content:center;
align-items:center;
height:100vh;
}

.container{
background:white;
padding:30px;
width:350px;
border-radius:10px;
box-shadow:0 0 10px rgba(0,0,0,0.2);
text-align:center;
}

input{
width:100%;
padding:10px;
margin:8px 0;
border:1px solid #ccc;
border-radius:5px;
}

button{
width:100%;
padding:10px;
background:#27ae60;
color:white;
border:none;
border-radius:5px;
font-size:16px;
cursor:pointer;
}

button:hover{
background:#1e8449;
}

</style>

</head>

<body>

<div class="container">

<h2>Student Login</h2>

<form action="<%=request.getContextPath()%>/StudentLoginServlet" method="post">

<input type="email" name="email" placeholder="Email" required>

<input type="password" name="password" placeholder="Password" required>

<button type="submit">Login</button>

</form>

</div>

<%
String error = request.getParameter("error");
if ("invalid".equals(error)) {
%>

<p style="color:red;">Invalid Email or Password</p>

<%
}
%>

</body>
</html>
