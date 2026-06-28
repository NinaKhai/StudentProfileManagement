package com.profile.controller;

import java.io.IOException;
import com.profile.dao.DBConnection;
import com.profile.model.ContactBean;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ContactServlet", urlPatterns = {"/ContactServlet"})
public class ContactServlet extends HttpServlet {

    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String emergency = request.getParameter("emergency");

    ContactBean contact = new ContactBean();

    contact.setPhone(phone);
    contact.setAddress(address);
    contact.setEmergency(emergency);

    try {

        Connection conn = DBConnection.getConnection();

        String sql = "INSERT INTO contacts (phone, address, emergency) VALUES (?, ?, ?)";

        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setString(1, contact.getPhone());
        ps.setString(2, contact.getAddress());
        ps.setString(3, contact.getEmergency());

        ps.executeUpdate();

        ps.close();
        conn.close();

        request.setAttribute("phone", contact.getPhone());
        request.setAttribute("address", contact.getAddress());
        request.setAttribute("emergency", contact.getEmergency());

        request.getRequestDispatcher("contact.jsp").forward(request, response);

    } catch (Exception e) {

        e.printStackTrace();

    }

}

}