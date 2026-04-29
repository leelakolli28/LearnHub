<%@ page import="java.sql.*" %>

<html>
<head>
<title>All Courses</title>

<style>
body{font-family:Arial;background:#f4f6f9;}
table{margin:auto;border-collapse:collapse;background:white;width:70%;}
th{background:#2c3e50;color:white;padding:10px;}
td{padding:10px;border:1px solid #ddd;text-align:center;}
</style>

</head>

<body>

<h2 align="center">Available Courses</h2>

<table>

<tr>
<th>Course ID</th>
<th>Course Name</th>
<th>Description</th>
<th>Enroll</th>
</tr>

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

/* CORRECT QUERY */
String query="SELECT course_id,course_title,course_description FROM courses";

ps=con.prepareStatement(query);

rs=ps.executeQuery();

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("course_id")%></td>

<td><%=rs.getString("course_title")%></td>

<td><%=rs.getString("course_description")%></td>

<td>
<a href="<%=request.getContextPath()%>/EnrollCourseServlet?courseId=<%=rs.getInt("course_id")%>">
Enroll
</a>
</td>

</tr>

<%
}

}catch(Exception e){
out.println(e);
}

%>

</table>
<br><br>

<div style="text-align:center;">
<a href="student-dashboard.jsp">Back to Dashboard</a>
</div>

</body>
</html>