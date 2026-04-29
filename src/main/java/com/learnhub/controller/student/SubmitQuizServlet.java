package com.learnhub.controller.student;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/SubmitQuizServlet")
public class SubmitQuizServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {

			int quizId = Integer.parseInt(request.getParameter("quizId"));

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/learnhub", "root", "root");

			PreparedStatement ps = con.prepareStatement("SELECT * FROM quiz_questions WHERE quiz_id=?");

			ps.setInt(1, quizId);

			ResultSet rs = ps.executeQuery();

			int score = 0;

			while (rs.next()) {

				int qid = rs.getInt("question_id");

				String correct = rs.getString("correct_answer");

				String studentAns = request.getParameter("q" + qid);

				if (correct.equals(studentAns)) {
					score++;
				}

			}

			response.getWriter().println("Your Score: " + score);

		} catch (Exception e) {
			e.printStackTrace();
		}

	}
}