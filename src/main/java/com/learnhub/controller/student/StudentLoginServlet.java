package com.learnhub.controller.student;

import java.io.IOException;

import com.learnhub.dao.UserDAO;
import com.learnhub.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/StudentLoginServlet")
public class StudentLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();

        User user = dao.loginUser(email, password);

        if (user != null && user.getRoleId() == 3) {

            
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            response.sendRedirect("student/student-dashboard.jsp");

        } else {

            response.sendRedirect("student/student-login.jsp?error=invalid");
        }
    }
}