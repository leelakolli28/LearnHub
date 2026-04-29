<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%
String quizId=request.getParameter("quizId");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Add Quiz Question</h2>

<form action="<%=request.getContextPath()%>/AddQuestionServlet" method="post">

Quiz ID<br>
<input type="number" name="quizId"><br><br>

Question<br>
<input type="text" name="question"><br><br>

Option A<br>
<input type="text" name="optionA"><br><br>

Option B<br>
<input type="text" name="optionB"><br><br>

Option C<br>
<input type="text" name="optionC"><br><br>

Option D<br>
<input type="text" name="optionD"><br><br>

Correct Answer<br>
<input type="text" name="answer"><br><br>

<button type="submit">Add Question</button>

</form>
</body>
</html>