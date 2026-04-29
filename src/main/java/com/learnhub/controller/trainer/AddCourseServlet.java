package com.learnhub.controller.trainer;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AddCourseServlet")
public class AddCourseServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String title = request.getParameter("title");
		String description = request.getParameter("description");

		HttpSession session = request.getSession();
		int trainerId = (int) session.getAttribute("userId");

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/learnhub", "root", "root");

			String query = "INSERT INTO courses(course_title,course_description,trainer_id) VALUES(?,?,?)";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setString(1, title);
			ps.setString(2, description);
			ps.setInt(3, trainerId);

			ps.executeUpdate();

			response.sendRedirect("trainer/trainer-dashboard.jsp");

		} catch (Exception e) {
			e.printStackTrace();
		}

	}
}