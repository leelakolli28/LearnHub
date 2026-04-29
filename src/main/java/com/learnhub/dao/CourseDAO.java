package com.learnhub.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.learnhub.model.Course;
import com.learnhub.util.DBConnection;

public class CourseDAO {

    public boolean addCourse(Course course) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO courses(course_title,course_description,trainer_id) VALUES(?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, course.getCourseTitle());
            ps.setString(2, course.getCourseDescription());
            ps.setInt(3, course.getTrainerId());

            int rows = ps.executeUpdate();

            if(rows > 0){
                status = true;
            }

        } catch(Exception e){
            e.printStackTrace();
        }

        return status;
    }

}