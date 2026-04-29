<%@ page import="java.sql.*" %>

<html>
<head>
<title>My Courses</title>

<style>
body{
font-family:Arial;
background:#f4f4f4;
}

h2{
text-align:center;
}

table{
margin:auto;
border-collapse:collapse;
background:white;
}

th,td{
padding:10px;
border:1px solid #333;
}

th{
background:#2c3e50;
color:white;
}

a{
display:block;
text-align:center;
margin-top:20px;
}

</style>

</head>

<body>

<h2>My Courses</h2>

<table>

<tr>
<th>Course ID</th>
<th>Course Title</th>
<th>Description</th>
<th>Update</th>
</tr>

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

int trainerId=(int)session.getAttribute("userId");

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

String query="SELECT * FROM courses WHERE trainer_id=?";

ps=con.prepareStatement(query);

ps.setInt(1,trainerId);

rs=ps.executeQuery();

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("course_id")%></td>

<td><%=rs.getString("course_title")%></td>

<td><%=rs.getString("course_description")%></td>

<td>

<a href="edit-course.jsp?id=<%=rs.getInt("course_id")%>">

Update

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

<a href="trainer-dashboard.jsp">Back to Dashboard</a>

</body>
</html>