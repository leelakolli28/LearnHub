<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>
<head>
<title>Student Register | LearnHub</title>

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

a{
color:#27ae60;
text-decoration:none;
}

</style>

</head>

<body>

<div class="container">

<h2>Student Registration</h2>

<form action="<%=request.getContextPath()%>/StudentRegisterServlet" method="post">

<input type="text" name="fullName" placeholder="Full Name" required>

<input type="email" name="email" placeholder="Email" required>

<input type="password" name="password" placeholder="Password" required>

<button type="submit">Register</button>

</form>

<p>Already Registered?</p>

<a href="<%=request.getContextPath()%>/student/student-login.jsp">Login Here</a>

</div>

</body>
</html>
