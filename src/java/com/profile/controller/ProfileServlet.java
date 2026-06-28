/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.profile.controller;

import java.io.IOException;
import java.io.PrintWriter;
import com.profile.dao.DBConnection;
import com.profile.model.ProfileBean;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author User
 */
@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet ProfileServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ProfileServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String name = request.getParameter("name");
    String studentId = request.getParameter("studentid");
    String programme = request.getParameter("program");
    String email = request.getParameter("email");
    String hobby = request.getParameter("hobbies");
    String intro = request.getParameter("intro");
    
    ProfileBean profile = new ProfileBean();

    profile.setStudentId(studentId);
    profile.setFullName(name);
    profile.setProgramme(programme);
    profile.setEmail(email);
    profile.setHobby(hobby);
    profile.setIntro(intro);
    
    try {

    Connection conn = DBConnection.getConnection();
    
    String sql = "INSERT INTO profiles "
        + "(student_id, full_name, programme, email, hobby, intro) "
        + "VALUES (?, ?, ?, ?, ?, ?)";

    PreparedStatement ps = conn.prepareStatement(sql);
    
    ps.setString(1, profile.getStudentId());
    ps.setString(2, profile.getFullName());
    ps.setString(3, profile.getProgramme());
    ps.setString(4, profile.getEmail());
    ps.setString(5, profile.getHobby());
    ps.setString(6, profile.getIntro());
    
    ps.executeUpdate();
    ps.close();
    conn.close();
    request.setAttribute("profile", profile);
    request.getRequestDispatcher("profile.jsp").forward(request, response);

    } catch (Exception e) {

        e.printStackTrace();

    }

}

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
