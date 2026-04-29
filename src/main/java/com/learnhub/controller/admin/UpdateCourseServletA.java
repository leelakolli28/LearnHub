package com.learnhub.controller.admin;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateCourseServletA")
public class UpdateCourseServletA extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String id = request.getParameter("id");
String title = request.getParameter("title");
String description = request.getParameter("description");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/learnhub","root","root");

PreparedStatement ps = con.prepareStatement(
"UPDATE courses SET course_title=?, course_description=? WHERE course_id=?");

ps.setString(1,title);
ps.setString(2,description);
ps.setInt(3,Integer.parseInt(id));

ps.executeUpdate();

response.sendRedirect("admin/manageCourses.jsp");

}catch(Exception e){
e.printStackTrace();
}

}
}