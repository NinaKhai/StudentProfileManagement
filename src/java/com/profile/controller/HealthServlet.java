package com.profile.controller;

import java.io.IOException;
import com.profile.dao.DBConnection;
import com.profile.model.HealthBean;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "HealthServlet", urlPatterns = {"/HealthServlet"})
public class HealthServlet extends HttpServlet {

    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String age = request.getParameter("age");
    String blood = request.getParameter("blood");
    String weight = request.getParameter("weight");
    String height = request.getParameter("height");
    String allergies = request.getParameter("allergies");
    String condition = request.getParameter("condition");

    HealthBean health = new HealthBean();

    health.setAge(age);
    health.setBlood(blood);
    health.setWeight(weight);
    health.setHeight(height);
    health.setAllergies(allergies);
    health.setCondition(condition);

    try {

        Connection conn = DBConnection.getConnection();

        String sql = "INSERT INTO healthcare "
                + "(age, blood, weight, height, allergies, condition) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setString(1, health.getAge());
        ps.setString(2, health.getBlood());
        ps.setString(3, health.getWeight());
        ps.setString(4, health.getHeight());
        ps.setString(5, health.getAllergies());
        ps.setString(6, health.getCondition());

        ps.executeUpdate();

        ps.close();
        conn.close();

        request.setAttribute("age", health.getAge());
        request.setAttribute("blood", health.getBlood());
        request.setAttribute("weight", health.getWeight());
        request.setAttribute("height", health.getHeight());
        request.setAttribute("allergies", health.getAllergies());
        request.setAttribute("condition", health.getCondition());

        request.getRequestDispatcher("health.jsp").forward(request, response);

    } catch (Exception e) {

        e.printStackTrace();

    }

}

}