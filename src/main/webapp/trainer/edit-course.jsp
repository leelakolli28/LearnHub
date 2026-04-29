<%@ page import="java.sql.*" %>

<%
int id=Integer.parseInt(request.getParameter("id"));

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

String query="SELECT * FROM courses WHERE course_id=?";

ps=con.prepareStatement(query);

ps.setInt(1,id);

rs=ps.executeQuery();

rs.next();
%>

<html>
<head>
<title>Edit Course</title>
</head>

<body>

<h2>Edit Course</h2>

<form action="<%=request.getContextPath()%>/UpdateCourseServlet" method="post">

<input type="hidden" name="id" value="<%=rs.getInt("course_id")%>">

Course Title

<input type="text" name="title"
value="<%=rs.getString("course_title")%>">

<br><br>

Description

<textarea name="description">
<%=rs.getString("course_description")%>
</textarea>

<br><br>

<button type="submit">Update Course</button>

</form>

</body>
</html>