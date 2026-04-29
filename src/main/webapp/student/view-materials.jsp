<%@ page import="java.sql.*, com.learnhub.model.User" %>

<%
User student = (User) session.getAttribute("user");
if(student == null){
    response.sendRedirect("student/student-login.jsp");
    return;
}

// Check courseId parameter
String courseIdStr = request.getParameter("courseId");
if(courseIdStr == null || courseIdStr.isEmpty()){
    out.println("<h3 style='color:red;'>No course selected. Please go back and select a course.</h3>");
    return;
}

int courseId = Integer.parseInt(courseIdStr);

// Check if student is enrolled in this course
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;
boolean isEnrolled = false;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/learnhub","root","root");

    String sqlCheck = "SELECT * FROM enrollments WHERE student_id=? AND course_id=?";
    ps = con.prepareStatement(sqlCheck);
    ps.setInt(1, student.getUserId());
    ps.setInt(2, courseId);
    rs = ps.executeQuery();

    if(rs.next()){
        isEnrolled = true;
    } else {
        out.println("<h3 style='color:red;'>You are not enrolled in this course. Cannot view materials.</h3>");
        return;
    }

    rs.close();
    ps.close();

    // Fetch course materials
    String sqlMaterials = "SELECT * FROM materials WHERE course_id=?";
    ps = con.prepareStatement(sqlMaterials);
    ps.setInt(1, courseId);
    rs = ps.executeQuery();

%>

<html>
<head>
<title>Course Materials</title>
</head>
<body>

<h2>Course Materials</h2>

<table border="1">
<tr>
<th>Title</th>
<th>Type</th>
<th>Open</th>
</tr>

<%
    while(rs.next()){
%>
<tr>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("material_type") %></td>
    <td>
        <a href="<%=request.getContextPath()%>/<%= rs.getString("file_path") %>" target="_blank">Open</a>
    </td>
</tr>
<%
    }

} catch(Exception e){
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
} finally {
    try { if(rs!=null) rs.close(); } catch(Exception ignored) {}
    try { if(ps!=null) ps.close(); } catch(Exception ignored) {}
    try { if(con!=null) con.close(); } catch(Exception ignored) {}
}
%>

</table>

</body>
</html>