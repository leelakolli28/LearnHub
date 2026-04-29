package com.learnhub.controller.trainer;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateCourseServlet")
public class UpdateCourseServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,HttpServletResponse response)
throws IOException{

int id=Integer.parseInt(request.getParameter("id"));

String title=request.getParameter("title");

String description=request.getParameter("description");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

String query="UPDATE courses SET course_title=?,course_description=? WHERE course_id=?";

PreparedStatement ps=con.prepareStatement(query);

ps.setString(1,title);
ps.setString(2,description);
ps.setInt(3,id);

ps.executeUpdate();

response.sendRedirect("trainer/view-courses.jsp");

}catch(Exception e){
e.printStackTrace();
}

}
}