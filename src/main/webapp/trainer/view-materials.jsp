<%@ page import="java.sql.*" %>

<html>
<head>
<title>Uploaded Materials | LearnHub</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
}

h2{
text-align:center;
}

table{
margin:auto;
border-collapse:collapse;
background:white;
width:70%;
}

th{
background:#2c3e50;
color:white;
padding:10px;
}

td{
padding:10px;
border:1px solid #ddd;
text-align:center;
}

tr:hover{
background:#f2f2f2;
}

a{
text-decoration:none;
color:#3498db;
}

</style>

</head>

<body>

<h2>Uploaded Course Materials</h2>

<table>

<tr>
<th>ID</th>
<th>Course ID</th>
<th>Title</th>
<th>Type</th>
<th>Open</th>
</tr>

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

String query="SELECT * FROM materials";

ps=con.prepareStatement(query);

rs=ps.executeQuery();

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("material_id")%></td>

<td><%=rs.getInt("course_id")%></td>

<td><%=rs.getString("title")%></td>

<td><%=rs.getString("material_type")%></td>

<td>

<a href="<%=request.getContextPath()%>/<%=rs.getString("file_path")%>" target="_blank">
View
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

<br>

<center>
<a href="trainer-dashboard.jsp">Back to Dashboard</a>
</center>

</body>
</html>