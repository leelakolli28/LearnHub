<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
<title>Add Course</title>

<style>
body{
font-family: Arial;
background:#f4f4f4;
}

.container{
width:400px;
margin:auto;
background:white;
padding:20px;
margin-top:100px;
border-radius:8px;
}

input,textarea{
width:100%;
padding:10px;
margin:10px 0;
}

button{
padding:10px;
background:#2c3e50;
color:white;
border:none;
width:100%;
}

</style>

</head>

<body>

<div class="container">

<h2>Add Course</h2>

<form action="<%=request.getContextPath()%>/AddCourseServlet" method="post">

<input type="text" name="title" placeholder="Course Title" required>

<textarea name="description" placeholder="Course Description"></textarea>

<button type="submit">Add Course</button>

</form>

<br>

<a href="trainer-dashboard.jsp">Back to Dashboard</a>

</div>

</body>
</html>