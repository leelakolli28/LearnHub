<%@ page import="java.sql.*, com.learnhub.model.User" %>

<%
User student = (User) session.getAttribute("user");
if (student == null) {
    response.sendRedirect("student/student-login.jsp");
    return;
}
int studentId = student.getUserId();
%>

<html>
<head>
    <title>My Courses</title>
</head>
<body>

<h2>My Enrolled Courses</h2>

<%
String msg = request.getParameter("msg");
if (msg != null) {
    if (msg.equals("success")) {
%>
<p style="color:green;">Enrolled successfully!</p>
<%
    } else if (msg.equals("already")) {
%>
<p style="color:orange;">You are already enrolled in this course.</p>
<%
    } else {
%>
<p style="color:red;">Something went wrong. Please try again.</p>
<%
    }
}
%>

<table border="1">
<tr>
    <th>Course</th>
    <th>Materials</th>
    <th>Quiz</th>
    <th>Action</th>
</tr>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/learnhub", "root", "root");

    // Get enrolled courses
    String sql = "SELECT c.course_id, c.course_title FROM courses c " +
                 "JOIN enrollments e ON c.course_id = e.course_id " +
                 "WHERE e.student_id = ?";
    ps = con.prepareStatement(sql);
    ps.setInt(1, studentId);
    rs = ps.executeQuery();

    while (rs.next()) {
        int courseId = rs.getInt("course_id");
        String courseTitle = rs.getString("course_title");

        // Fetch quiz for this course
        PreparedStatement psQuiz = con.prepareStatement("SELECT quiz_id FROM quizzes WHERE course_id=?");
        psQuiz.setInt(1, courseId);
        ResultSet rsQuiz = psQuiz.executeQuery();
        String quizLink = "No Quiz Available";
        int quizId = -1;
        if(rsQuiz.next()){
            quizId = rsQuiz.getInt("quiz_id");
            quizLink = "<a href='take-quiz.jsp?quizId=" + quizId + "'>Take Quiz</a>";
        }
        rsQuiz.close();
        psQuiz.close();
%>
<tr>
    <td><%= courseTitle %></td>
    <td><a href="view-materials.jsp?courseId=<%= courseId %>">View Materials</a></td>
    <td><%= quizLink %></td>
    <td>Already Enrolled</td>
</tr>
<%
    }
    rs.close();
    ps.close();

    // Show available courses to enroll
    String sql2 = "SELECT course_id, course_title FROM courses " +
                  "WHERE course_id NOT IN (SELECT course_id FROM enrollments WHERE student_id = ?)";
    ps = con.prepareStatement(sql2);
    ps.setInt(1, studentId);
    rs = ps.executeQuery();

    while (rs.next()) {
        int courseId = rs.getInt("course_id");
%>
<tr>
    <td><%= rs.getString("course_title") %></td>
    <td colspan="2">-</td>
    <td>
        <a href="EnrollCourseServlet?courseId=<%= courseId %>">Enroll</a>
    </td>
</tr>
<%
    }

} catch (Exception e) {
    out.println(e);
} finally {
    try { if (rs != null) rs.close(); } catch (Exception ignored) {}
    try { if (ps != null) ps.close(); } catch (Exception ignored) {}
    try { if (con != null) con.close(); } catch (Exception ignored) {}
}
%>

</table>
</body>
</html>