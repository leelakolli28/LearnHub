<%@ page import="java.sql.*" %>

<html>
<head>
<title>My Quizzes | LearnHub</title>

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
margin:30px auto;
border-collapse:collapse;
background:white;
width:70%;
box-shadow:0px 0px 10px #ccc;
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

a{
text-decoration:none;
color:#3498db;
font-weight:bold;
}

a:hover{
color:#1abc9c;
}

.back{
display:block;
text-align:center;
margin-top:20px;
}

</style>

</head>

<body>

<h2>My Created Quizzes</h2>

<table>

<tr>
<th>Quiz ID</th>
<th>Quiz Title</th>
<th>Duration (Minutes)</th>
<th>Total Marks</th>
<th>Total Questions</th>
<th>Action</th>
</tr>

<%

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

String query =
"SELECT q.quiz_id, q.quiz_title, q.duration_minutes, q.total_marks, " +
"COUNT(que.question_id) AS total_questions " +
"FROM quizzes q " +
"LEFT JOIN quiz_questions que ON q.quiz_id = que.quiz_id " +
"GROUP BY q.quiz_id, q.quiz_title, q.duration_minutes, q.total_marks";

ps = con.prepareStatement(query);

rs = ps.executeQuery();

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("quiz_id")%></td>

<td><%=rs.getString("quiz_title")%></td>

<td><%=rs.getInt("duration_minutes")%></td>

<td><%=rs.getInt("total_marks")%></td>

<td><%=rs.getInt("total_questions")%></td>

<td>

<a href="add-question.jsp?quizId=<%=rs.getInt("quiz_id")%>">
Add Question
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

<div class="back">
<a href="trainer-dashboard.jsp">Back to Dashboard</a>
</div>

</body>
</html>