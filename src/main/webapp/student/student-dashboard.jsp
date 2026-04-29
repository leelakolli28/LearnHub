<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.learnhub.model.User" %>

<%
User student = (User) session.getAttribute("user");

if(student == null){
	response.sendRedirect(request.getContextPath()+"/student/student-login.jsp");    return;
}
%>

<html>
<head>
<title>Student Dashboard | LearnHub</title>

<style>

body{
font-family:Arial;
margin:0;
background:#f4f6f9;
}

.navbar{
background:#2c3e50;
color:white;
padding:15px;
}

.sidebar{
width:220px;
height:100vh;
background:#34495e;
float:left;
padding-top:20px;
}

.sidebar a{
display:block;
color:white;
padding:12px;
text-decoration:none;
}

.sidebar a:hover{
background:#1abc9c;
}

.content{
margin-left:230px;
padding:20px;
}

.card{
background:white;
padding:20px;
margin:10px;
border-radius:8px;
box-shadow:0px 0px 5px #ccc;
display:inline-block;
width:220px;
text-align:center;
}

.card:hover{
transform:scale(1.05);
transition:0.2s;
cursor:pointer;
}

</style>

</head>

<body>

<div class="navbar">
<h2>LearnHub Student Panel</h2>
</div>

<div class="sidebar">

<a href="student-dashboard.jsp">Dashboard</a>

<a href="view-courses.jsp">All Courses</a>

<a href="my-courses.jsp">My Enrolled Courses</a>

<a href="view-materials.jsp">Course Materials</a>

<a href="take-quiz.jsp">Take Quiz</a>

<a href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>

</div>

<div class="content">

<h2>Welcome <%=student.getFullName()%></h2>

<a href="view-courses.jsp" style="text-decoration:none;color:black;">
<div class="card">
<h3>All Courses</h3>
<p>Explore available courses</p>
</div>
</a>

<a href="my-courses.jsp" style="text-decoration:none;color:black;">
<div class="card">
<h3>My Courses</h3>
<p>Courses you enrolled</p>
</div>
</a>

<a href="view-materials.jsp" style="text-decoration:none;color:black;">
<div class="card">
<h3>Course Materials</h3>
<p>Access PDFs & Videos</p>
</div>
</a>

<a href="take-quiz.jsp" style="text-decoration:none;color:black;">
<div class="card">
<h3>Take Quiz</h3>
<p>Attempt quizzes</p>
</div>
</a>

</div>

</body>
</html>