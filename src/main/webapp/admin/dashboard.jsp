<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="com.learnhub.model.User" %>
<%
    User admin = (User) session.getAttribute("admin");
    if(admin == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | LearnHub</title>

<style>
body{
    font-family: Arial;
    margin:0;
    background:#f4f6f9;
}

.navbar{
    background:#2c3e50;
    padding:15px;
    color:white;
}

.sidebar{
    width:200px;
    height:100vh;
    background:#34495e;
    float:left;
    padding-top:20px;
}

.sidebar a{
    display:block;
    color:white;
    padding:10px;
    text-decoration:none;
}

.sidebar a:hover{
    background:#1abc9c;
}

.content{
    margin-left:210px;
    padding:20px;
}

.card{
    background:white;
    padding:20px;
    margin:10px;
    border-radius:8px;
    box-shadow:0px 0px 5px #ccc;
    display:inline-block;
    width:200px;
    text-align:center;
}
</style>

</head>

<body>

<div class="navbar">
    <h2>LearnHub Admin Panel</h2>
</div>


<div class="sidebar">
    <a href="dashboard.jsp">Dashboard</a>
	<a href="manageCourses.jsp">Manage Courses</a>
	<a href="<%=request.getContextPath()%>/admin/view-users.jsp">View Users</a>
    <a href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>
</div>

<div class="content">

<h2>Welcome, <%=admin.getFullName()%></h2>

<a href="manageCourses.jsp" style="text-decoration:none;color:black;">
<div class="card">
<h3>Courses</h3>
<p>Manage Courses</p>
</div>
</a>

<a href="<%=request.getContextPath()%>/admin/view-users.jsp" style="text-decoration:none;color:black;">
<div class="card">
<h3>Students</h3>
<p>View Registered Users</p>
</div>
</a>

<a href="reports.jsp" style="text-decoration:none;color:black;">
<div class="card">
<h3>Reports</h3>
<p>Analytics</p>
</div>
</a>

</div>
</body>
</html>