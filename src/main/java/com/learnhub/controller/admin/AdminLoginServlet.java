package com.learnhub.controller.admin;

import java.io.IOException;

import com.learnhub.dao.UserDAO;
import com.learnhub.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();

        User user = dao.loginUser(email, password);

        if(user != null && user.getRoleId() == 1){

            HttpSession session = request.getSession();

            session.setAttribute("admin", user);
            session.setAttribute("userId", user.getUserId());   // important

            response.sendRedirect("admin/dashboard.jsp");

        } else {

            response.sendRedirect("admin/login.jsp?error=invalid");
        }
    }
}