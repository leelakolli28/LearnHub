<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>LearnHub Home</title>

<style>

body{
font-family: Arial;
text-align:center;
background:#f2f2f2;
margin-top:120px;
}

.container{
width:400px;
margin:auto;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0px 0px 10px gray;
}

button{
width:100%;
padding:10px;
margin:8px 0;
border:none;
background:#3498db;
color:white;
font-size:16px;
border-radius:5px;
cursor:pointer;
}

button:hover{
background:#2980b9;
}

</style>

</head>

<body>

<div class="container">

<h2>Welcome to LearnHub</h2>


<h3>Admin</h3>

<a href="admin/login.jsp">
<button>Admin Login</button>
</a>
<h3>Trainer</h3>

<a href="trainer/trainer-register.jsp">
<button>Trainer Register</button>
</a>



<h3>Student</h3>

<a href="student/student-register.jsp">
<button>Student Register</button>
</a>





</div>

</body>
</html>