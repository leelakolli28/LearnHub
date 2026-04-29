<%@ page import="java.sql.*" %>

<html>
<head>
<title>Manage Courses | LearnHub</title>

<style>

body{
    font-family:Arial;
    background:#f4f6f9;
    margin:0;
}

h2{
    text-align:center;
    margin-top:30px;
}

table{
    width:80%;
    margin:auto;
    border-collapse:collapse;
    background:white;
    box-shadow:0 0 10px rgba(0,0,0,0.1);
}

th{
    background:#2c3e50;
    color:white;
    padding:12px;
}

td{
    padding:10px;
    text-align:center;
    border:1px solid #ddd;
}

tr:hover{
    background:#f2f2f2;
}

.btn-edit{
    background:#3498db;
    color:white;
    padding:5px 10px;
    text-decoration:none;
    border-radius:4px;
}

.btn-delete{
    background:#e74c3c;
    color:white;
    padding:5px 10px;
    text-decoration:none;
    border-radius:4px;
}

.btn-edit:hover{
    background:#2980b9;
}

.btn-delete:hover{
    background:#c0392b;
}

.back{
    display:block;
    text-align:center;
    margin-top:20px;
    font-weight:bold;
    text-decoration:none;
}

</style>

</head>

<body>

<h2>Manage Courses</h2>

<p style="text-align:center;">Here Admin can view and manage all courses added by trainers.</p>

<table>

<tr>
<th>ID</th>
<th>Course Name</th>
<th>Description</th>
<th>Trainer</th>
<th>Edit</th>
<th>Delete</th>
</tr>

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

String query="SELECT c.course_id,c.course_title,c.course_description,u.full_name FROM courses c JOIN users u ON c.trainer_id=u.user_id";

ps=con.prepareStatement(query);

rs=ps.executeQuery();

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("course_id")%></td>

<td><%=rs.getString("course_title")%></td>

<td><%=rs.getString("course_description")%></td>

<td><%=rs.getString("full_name")%></td>

<td>
<a class="btn-edit" 
href="<%=request.getContextPath()%>/admin/edit-course.jsp?id=<%=rs.getInt("course_id")%>">
Edit
</a>
</td>

<td>
<a class="btn-delete"
onclick="return confirm('Are you sure you want to delete this course?');"
href="<%=request.getContextPath()%>/DeleteCourseServlet?id=<%=rs.getInt("course_id")%>">
Delete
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

<a class="back" href="dashboard.jsp">⬅ Back to Dashboard</a>

</body>
</html>