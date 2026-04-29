<%@ page import="java.sql.*, com.learnhub.model.User" %>

<%
User student = (User) session.getAttribute("user");
if(student == null){
    response.sendRedirect("student/student-login.jsp");
    return;
}

// Validate quizId parameter
String quizIdStr = request.getParameter("quizId");
if(quizIdStr == null || quizIdStr.isEmpty()){
    out.println("<h3 style='color:red;'>No quiz selected. Please go back and select a quiz.</h3>");
    return;
}

int quizId = Integer.parseInt(quizIdStr);

// Check if student is enrolled in this course
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/learnhub","root","root");

    // Get course_id for this quiz
    ps = con.prepareStatement("SELECT course_id FROM quizzes WHERE quiz_id=?");
    ps.setInt(1, quizId);
    rs = ps.executeQuery();
    int courseId = -1;
    if(rs.next()){
        courseId = rs.getInt("course_id");
    } else {
        out.println("<h3 style='color:red;'>Quiz not found.</h3>");
        return;
    }
    rs.close();
    ps.close();

    // Check if student is enrolled
    ps = con.prepareStatement("SELECT * FROM enrollments WHERE student_id=? AND course_id=?");
    ps.setInt(1, student.getUserId());
    ps.setInt(2, courseId);
    rs = ps.executeQuery();
    if(!rs.next()){
        out.println("<h3 style='color:red;'>You are not enrolled in this course. Cannot take the quiz.</h3>");
        return;
    }
    rs.close();
    ps.close();

    // Fetch quiz questions
    ps = con.prepareStatement("SELECT question_id, question, option_a, option_b, option_c, option_d FROM quiz_questions WHERE quiz_id=?");
    ps.setInt(1, quizId);
    rs = ps.executeQuery();
%>

<html>
<head>
    <title>Take Quiz</title>
    <style>
.question-box {
    border: 1px solid #ccc;
    border-radius: 5px;
    padding: 10px;
    margin-bottom: 20px;
    background-color: #f9f9f9;
}
.question-box p {
    margin-bottom: 10px;
    font-weight: bold;
}
.question-box label {
    display: block;
    margin-bottom: 5px;
    padding-left: 5px; /* uniform padding */
}
</style>
</head>
<body>

<h2>Quiz</h2>

<form action="SubmitQuizServlet" method="post">
<%
    int qNo = 1;
    while(rs.next()){
        int questionId = rs.getInt("question_id");
        String optionA = rs.getString("option_a") != null ? rs.getString("option_a") : "N/A";
        String optionB = rs.getString("option_b") != null ? rs.getString("option_b") : "N/A";
        String optionC = rs.getString("option_c") != null ? rs.getString("option_c") : "N/A";
        String optionD = rs.getString("option_d") != null ? rs.getString("option_d") : "N/A";
%>
   <div class="question-box">
    <p>Q<%= qNo %>: <%= rs.getString("question") %></p>
    <label><input type="radio" name="answer_<%= questionId %>" value="A"> <%= rs.getString("option_a") != null ? rs.getString("option_a") : "N/A" %></label>
    <label><input type="radio" name="answer_<%= questionId %>" value="B"> <%= rs.getString("option_b") != null ? rs.getString("option_b") : "N/A" %></label>
    <label><input type="radio" name="answer_<%= questionId %>" value="C"> <%= rs.getString("option_c") != null ? rs.getString("option_c") : "N/A" %></label>
    <label><input type="radio" name="answer_<%= questionId %>" value="D"> <%= rs.getString("option_d") != null ? rs.getString("option_d") : "N/A" %></label>
</div>
<%
        qNo++;
    }
%>
    <input type="hidden" name="quizId" value="<%= quizId %>">
    <br>
    <input type="submit" value="Submit Quiz">
</form>

</body>
</html>

<%
} catch(Exception e){
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
} finally {
    try { if(rs!=null) rs.close(); } catch(Exception ignored) {}
    try { if(ps!=null) ps.close(); } catch(Exception ignored) {}
    try { if(con!=null) con.close(); } catch(Exception ignored) {}
}
%>