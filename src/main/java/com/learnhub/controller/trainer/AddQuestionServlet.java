package com.learnhub.controller.trainer;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddQuestionServlet")
public class AddQuestionServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String quizId = request.getParameter("quizId");
		String question = request.getParameter("question");
		String a = request.getParameter("optionA");
		String b = request.getParameter("optionB");
		String c = request.getParameter("optionC");
		String d = request.getParameter("optionD");
		String answer = request.getParameter("answer");

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/learnhub", "root", "root");

			PreparedStatement ps = con.prepareStatement(
					"INSERT INTO quiz_questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_answer) VALUES(?,?,?,?,?,?,?)");

			ps.setInt(1, Integer.parseInt(quizId));
			ps.setString(2, question);
			ps.setString(3, a);
			ps.setString(4, b);
			ps.setString(5, c);
			ps.setString(6, d);
			ps.setString(7, answer);

			ps.executeUpdate();

			response.sendRedirect("trainer/trainer-dashboard.jsp");

		} catch (Exception e) {
			e.printStackTrace();
		}

	}
}