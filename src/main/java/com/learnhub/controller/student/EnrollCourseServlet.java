package com.learnhub.controller.student;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import com.learnhub.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/EnrollCourseServlet")
public class EnrollCourseServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User student = (User) session.getAttribute("user");

        if (student == null) {
            response.sendRedirect("student/student-login.jsp");
            return;
        }

        int studentId = student.getUserId();
        String courseIdStr = request.getParameter("courseId");

        if (courseIdStr == null || courseIdStr.isEmpty()) {
            response.sendRedirect("student/my-courses.jsp?msg=error");
            return;
        }

        int courseId = Integer.parseInt(courseIdStr);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/learnhub", "root", "root");
                 PreparedStatement ps = con.prepareStatement(
                         "INSERT INTO enrollments(student_id, course_id) VALUES (?, ?)")) {

                ps.setInt(1, studentId);
                ps.setInt(2, courseId);
                ps.executeUpdate();

                // Success
                response.sendRedirect("student/my-courses.jsp?msg=success");
                return;
            }
        } catch (java.sql.SQLIntegrityConstraintViolationException e) {
            // Duplicate enrollment
            response.sendRedirect("student/my-courses.jsp?msg=already");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("student/my-courses.jsp?msg=error");
        }
    }
}