<%@ page import="java.sql.*" %>

<html>
<head>
<title>Reports | LearnHub</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
}

h2{
text-align:center;
}

.container{
display:flex;
justify-content:center;
flex-wrap:wrap;
}

.card{
background:white;
width:200px;
margin:20px;
padding:20px;
text-align:center;
border-radius:8px;
box-shadow:0 0 10px #ccc;
}

.number{
font-size:30px;
color:#3498db;
}

</style>

</head>

<body>

<h2>System Reports</h2>

<div class="container">

<%

Connection con=null;

int totalUsers=0;
int totalStudents=0;
int totalTrainers=0;
int totalCourses=0;
int totalEnrollments=0;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

Statement st=con.createStatement();

ResultSet rs1=st.executeQuery("SELECT COUNT(*) FROM users");
if(rs1.next()) totalUsers=rs1.getInt(1);

ResultSet rs2=st.executeQuery("SELECT COUNT(*) FROM users WHERE role_id=3");
if(rs2.next()) totalStudents=rs2.getInt(1);

ResultSet rs3=st.executeQuery("SELECT COUNT(*) FROM users WHERE role_id=2");
if(rs3.next()) totalTrainers=rs3.getInt(1);

ResultSet rs4=st.executeQuery("SELECT COUNT(*) FROM courses");
if(rs4.next()) totalCourses=rs4.getInt(1);

ResultSet rs5=st.executeQuery("SELECT COUNT(*) FROM enrollments");
if(rs5.next()) totalEnrollments=rs5.getInt(1);

}catch(Exception e){
out.println(e);
}

%>

<div class="card">
<h3>Total Users</h3>
<p class="number"><%=totalUsers%></p>
</div>

<div class="card">
<h3>Total Students</h3>
<p class="number"><%=totalStudents%></p>
</div>

<div class="card">
<h3>Total Trainers</h3>
<p class="number"><%=totalTrainers%></p>
</div>

<div class="card">
<h3>Total Courses</h3>
<p class="number"><%=totalCourses%></p>
</div>

<div class="card">
<h3>Total Enrollments</h3>
<p class="number"><%=totalEnrollments%></p>
</div>

</div>

<br>

<div style="text-align:center;">
<a href="dashboard.jsp">Back to Dashboard</a>
</div>

</body>
</html>