<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
<title>Upload Course Material | LearnHub</title>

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

label{
font-weight:bold;
}

input, select{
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

.success{
color:green;
text-align:center;
margin-bottom:10px;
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

<h2>Upload Course Material</h2>

<%
if(request.getParameter("success")!=null){
%>
<p class="success">Material Uploaded Successfully</p>
<%
}
%>

<form action="<%=request.getContextPath()%>/UploadMaterialServlet"
method="post" enctype="multipart/form-data">

<label>Course ID</label>
<input type="number" name="courseId" required>

<label>Material Title</label>
<input type="text" name="title" placeholder="Enter material title" required>

<label>Material Type</label>
<select name="type" required>
<option value="">Select Type</option>
<option value="PDF">PDF</option>
<option value="VIDEO">VIDEO</option>
<option value="TEXT">TEXT</option>
</select>

<label>Upload File</label>
<input type="file" name="file" required>

<button type="submit">Upload Material</button>

</form>

<a href="trainer-dashboard.jsp">Back to Dashboard</a>

</div>

</body>
</html>