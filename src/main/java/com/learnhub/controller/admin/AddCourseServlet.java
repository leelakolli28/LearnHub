//package com.learnhub.controller.admin;
//
//import java.io.IOException;
//
//import com.learnhub.dao.CourseDAO;
//import com.learnhub.model.Course;
//
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.*;
//
//@WebServlet("/AddCourseServlet")
//public class AddCourseServlet extends HttpServlet {
//
//    protected void doPost(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        String title = request.getParameter("title");
//        String description = request.getParameter("description");
//        int trainerId = Integer.parseInt(request.getParameter("trainerId"));
//
//        Course course = new Course();
//        course.setCourseTitle(title);
//        course.setCourseDescription(description);
//        course.setTrainerId(trainerId);
//
//        CourseDAO dao = new CourseDAO();
//
//        boolean status = dao.addCourse(course);
//
//        if(status){
//            response.sendRedirect("admin/manageCourses.jsp?success=1");
//        }else{
//            response.sendRedirect("admin/manageCourses.jsp?error=1");
//        }
//
//    }
//
//}