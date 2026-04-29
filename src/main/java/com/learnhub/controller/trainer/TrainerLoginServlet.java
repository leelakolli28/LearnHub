package com.learnhub.controller.trainer;

import java.io.IOException;

import com.learnhub.dao.UserDAO;
import com.learnhub.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/TrainerLoginServlet")
public class TrainerLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response
            ) throws ServletException, IOException {

    	
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();

        User user = dao.loginUser(email, password);

        if (user != null && user.getRoleId() == 2) {

            HttpSession session = request.getSession();
            session.setAttribute("trainer", user);
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("name", user.getFullName());

            response.sendRedirect("trainer/trainer-dashboard.jsp");

        } else {

            response.sendRedirect("trainer/trainer-login.jsp?error=invalid");
        }
    }
}