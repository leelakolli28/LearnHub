<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.learnhub.model.User" %>

<%
User trainer = (User) session.getAttribute("trainer");

if(trainer == null){
    response.sendRedirect(request.getContextPath() + "/trainer/trainer-login.jsp");
    return;
}
%>
<html>
<head>
<title>Trainer Dashboard | LearnHub</title>

<style>

body{
font-family:Arial;
margin:0;
background:#f4f6f9;
}

.navbar{
background:#2c3e50;
color:white;
padding:15px;
}

.sidebar{
width:220px;
height:100vh;
background:#34495e;
float:left;
padding-top:20px;
}

.sidebar a{
display:block;
color:white;
padding:12px;
text-decoration:none;
}

.sidebar a:hover{
background:#1abc9c;
}

.content{
margin-left:230px;
padding:20px;
}

.card{
background:white;
padding:20px;
margin:10px;
border-radius:8px;
box-shadow:0px 0px 5px #ccc;
display:inline-block;
width:220px;
text-align:center;
}

.card:hover{
transform:scale(1.05);
transition:0.2s;
cursor:pointer;
}

</style>

</head>

<body>

<div class="navbar">
<h2>LearnHub Trainer Panel</h2>
</div>

<div class="sidebar">

<a href="trainer-dashboard.jsp">Dashboard</a>

<a href="add-course.jsp">Add Course</a>

<a href="view-courses.jsp">View My Courses</a>

<a href="upload-material.jsp">Upload Course Material</a>

<a href="create-quiz.jsp">Create Quiz</a>
<a href="view-quizzes.jsp">My Quizzes</a>
<a href="view-materials.jsp">View Materials</a>

<a href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>

</div>

<div class="content">

<h2>Welcome <%=trainer.getFullName()%></h2>

<a href="add-course.jsp" style="text-decoration:none;color:black;">
<div class="card">
<h3>Add Course</h3>
<p>Create new course</p>
</div>
</a>

<a href="view-courses.jsp" style="text-decoration:none;color:black;">
<div class="card">
<h3>My Courses</h3>
<p>View courses created by you</p>
</div>
</a>

<a href="upload-material.jsp" style="text-decoration:none;color:black;">
<div class="card">
<h3>Upload Material</h3>
<p>Upload PDF or Video</p>
</div>
</a>

<a href="create-quiz.jsp" style="text-decoration:none;color:black;">
<div class="card">
<h3>Create Quiz</h3>
<p>Add quiz for students</p>
</div>
</a>

</div>

</body>
</html>