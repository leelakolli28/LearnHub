<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
<title>Create Quiz | LearnHub</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
margin:0;
}

.container{
width:400px;
margin:80px auto;
background:white;
padding:30px;
border-radius:8px;
box-shadow:0px 0px 10px #ccc;
}

h2{
text-align:center;
}

input{
width:100%;
padding:10px;
margin-top:5px;
margin-bottom:15px;
border:1px solid #ccc;
border-radius:5px;
}

button{
width:100%;
padding:10px;
background:#2c3e50;
color:white;
border:none;
border-radius:5px;
cursor:pointer;
}

button:hover{
background:#1abc9c;
}

a{
display:block;
text-align:center;
margin-top:15px;
text-decoration:none;
color:#2c3e50;
}

</style>

</head>

<body>

<div class="container">

<h2>Create Quiz</h2>

<form action="<%=request.getContextPath()%>/CreateQuizServlet" method="post">

<label>Course ID</label>
<input type="number" name="courseId" required>

<label>Quiz Title</label>
<input type="text" name="title" required>

<label>Duration (minutes)</label>
<input type="number" name="duration" required>

<label>Total Marks</label>
<input type="number" name="marks" required>

<button type="submit">Create Quiz</button>

</form>

<a href="trainer-dashboard.jsp">Back to Dashboard</a>

</div>

</body>
</html>