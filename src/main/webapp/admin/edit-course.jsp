<%@ page import="java.sql.*" %>

<%
String id = request.getParameter("id");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

String title = "";
String description = "";

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

ps = con.prepareStatement(
"SELECT course_title, course_description FROM courses WHERE course_id=?");

ps.setInt(1, Integer.parseInt(id));

rs = ps.executeQuery();

if(rs.next()){
title = rs.getString("course_title");
description = rs.getString("course_description");
}

}catch(Exception e){
out.println(e);
}
%>

<html>
<head>
<title>Edit Course</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
}

form{
width:400px;
margin:auto;
background:white;
padding:20px;
border-radius:8px;
box-shadow:0 0 10px #ccc;
}

input,textarea{
width:100%;
padding:8px;
margin:8px 0;
}

button{
background:#3498db;
color:white;
border:none;
padding:10px;
width:100%;
}

</style>

</head>

<body>

<h2 style="text-align:center;">Edit Course</h2>

<form action="<%=request.getContextPath()%>/UpdateCourseServlet" method="post">

<input type="hidden" name="id" value="<%=id%>">

Course Title
<input type="text" name="title" value="<%=title%>">

Description
<textarea name="description"><%=description%></textarea>

<button type="submit">Update Course</button>

</form>

</body>
</html>