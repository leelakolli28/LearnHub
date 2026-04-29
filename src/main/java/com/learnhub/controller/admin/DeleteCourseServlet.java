package com.learnhub.controller.admin;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DeleteCourseServlet")
public class DeleteCourseServlet extends HttpServlet{

protected void doGet(HttpServletRequest request,HttpServletResponse response)
throws IOException{

int id=Integer.parseInt(request.getParameter("id"));

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

String query="DELETE FROM courses WHERE course_id=?";

PreparedStatement ps=con.prepareStatement(query);

ps.setInt(1,id);

ps.executeUpdate();

response.sendRedirect("admin/manageCourses.jsp");

}catch(Exception e){
e.printStackTrace();
}

}
}