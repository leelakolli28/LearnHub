package com.learnhub.controller.trainer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/UploadMaterialServlet")
@MultipartConfig
public class UploadMaterialServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {

			int courseId = Integer.parseInt(request.getParameter("courseId"));
			String title = request.getParameter("title");
			String type = request.getParameter("type");

			Part filePart = request.getPart("file");
			String fileName = filePart.getSubmittedFileName();

			String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";

			File uploadDir = new File(uploadPath);

			if (!uploadDir.exists()) {
				uploadDir.mkdir();
			}

			filePart.write(uploadPath + File.separator + fileName);

			// DATABASE INSERT
			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection(
					"jdbc:mysql://localhost:3306/learnhub", "root", "root");

			String sql = "INSERT INTO materials(course_id,title,file_path,material_type) VALUES(?,?,?,?)";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setInt(1, courseId);
			ps.setString(2, title);
			ps.setString(3, "uploads/" + fileName);
			ps.setString(4, type);

			ps.executeUpdate();

			con.close();

			response.sendRedirect("trainer/upload-material.jsp?success=1");

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}