<%@ page import="java.sql.*" %>

<%
int quizId=Integer.parseInt(request.getParameter("quizId"));
%>

<form action="<%=request.getContextPath()%>/SubmitQuizServlet" method="post">

<input type="hidden" name="quizId" value="<%=quizId%>">

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

String sql="SELECT * FROM quiz_questions WHERE quiz_id=?";

ps=con.prepareStatement(sql);

ps.setInt(1,quizId);

rs=ps.executeQuery();

while(rs.next()){
%>

<p><%=rs.getString("question")%></p>

<input type="radio" name="q<%=rs.getInt("question_id")%>" value="A"> <%=rs.getString("option_a")%><br>
<input type="radio" name="q<%=rs.getInt("question_id")%>" value="B"> <%=rs.getString("option_b")%><br>
<input type="radio" name="q<%=rs.getInt("question_id")%>" value="C"> <%=rs.getString("option_c")%><br>
<input type="radio" name="q<%=rs.getInt("question_id")%>" value="D"> <%=rs.getString("option_d")%><br>

<hr>

<%
}
%>

<button type="submit">Submit Quiz</button>

</form>