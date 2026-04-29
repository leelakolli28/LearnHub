package com.learnhub.controller.trainer;

import java.io.IOException;

import com.learnhub.dao.UserDAO;
import com.learnhub.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/TrainerRegisterServlet")
public class TrainerRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = new User();
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPassword(password);
        user.setRoleId(2);   // 2 = TRAINER

        UserDAO dao = new UserDAO();
        dao.registerUser(user);

        response.sendRedirect("trainer/trainer-login.jsp");
    }
}