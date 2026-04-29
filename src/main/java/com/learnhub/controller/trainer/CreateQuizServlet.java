package com.learnhub.controller.trainer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/CreateQuizServlet")
public class CreateQuizServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String courseId = request.getParameter("courseId");
		String title = request.getParameter("title");
		String duration = request.getParameter("duration");
		String marks = request.getParameter("marks");

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/learnhub", "root", "root");

			PreparedStatement ps = con.prepareStatement(
					"INSERT INTO quizzes(course_id,quiz_title,duration_minutes,total_marks) VALUES(?,?,?,?)");

			ps.setInt(1, Integer.parseInt(courseId));
			ps.setString(2, title);
			ps.setInt(3, Integer.parseInt(duration));
			ps.setInt(4, Integer.parseInt(marks));

			ps.executeUpdate();

			response.sendRedirect("trainer/trainer-dashboard.jsp");

		} catch (Exception e) {
			e.printStackTrace();
		}

	}
}