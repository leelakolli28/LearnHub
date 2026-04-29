<%@ page import="java.sql.*" %>

<html>
<head>
<title>View Users | LearnHub</title>

<style>
body{
    font-family: Arial, sans-serif;
    background:#f4f6f9;
    margin:0;
}

h2{
    text-align:center;
    margin-top:30px;
}

table{
    margin:30px auto;
    border-collapse:collapse;
    background:white;
    width:70%;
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
</style>
</head>

<body>

<h2>All Registered Users</h2>

<table>

<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Role</th>
</tr>

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

String query="SELECT user_id, full_name, email, role_id FROM users";

ps=con.prepareStatement(query);

rs=ps.executeQuery();

while(rs.next()){

String role="";

int roleId=rs.getInt("role_id");

if(roleId==1){
role="Admin";
}
else if(roleId==2){
role="Trainer";
}
else if(roleId==3){
role="Student";
}
%>

<tr>
<td><%=rs.getInt("user_id")%></td>
<td><%=rs.getString("full_name")%></td>
<td><%=rs.getString("email")%></td>
<td><%=role%></td>
</tr>

<%
}

}catch(Exception e){
out.println(e);
}

%>

</table>

<br>

<a href="dashboard.jsp">Back to Dashboard</a>

</body>
</html>