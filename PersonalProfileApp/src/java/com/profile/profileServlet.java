/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Admin
 */
public class profileServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        String name = request.getParameter("Name");
        String studentId = request.getParameter("Student ID");
        String programme = request.getParameter("Programme");
        String email = request.getParameter("Email");
        String hobbies = request.getParameter("Hobbies");
        String bio = request.getParameter("Short Self-Introduction");

        try {
            Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfilesDB");

            if ("delete".equals(action)) {
                // Option C: Delete Profile
                String delId = request.getParameter("id");
                String sql = "DELETE FROM PROFILE WHERE STUDENTID = ?";
                PreparedStatement stmt = conn.prepareStatement(sql);
                stmt.setString(1, delId);
                stmt.executeUpdate();
                stmt.close();
                conn.close();

                request.getRequestDispatcher("/viewProfiles.jsp").forward(request, response);

            } else if ("update".equals(action)) {
                // Option B: Update Profile
                ProfileBean profile = new ProfileBean(studentId, name, programme, email, hobbies, bio);
                String sql = "UPDATE PROFILE SET NAME = ?, PROGRAMME = ?, EMAIL = ?, HOBBIES = ?, INTRODUCTION = ? WHERE STUDENTID = ?";
                PreparedStatement stmt = conn.prepareStatement(sql);
                stmt.setString(1, profile.getName());
                stmt.setString(2, profile.getProgramme());
                stmt.setString(3, profile.getEmail());
                stmt.setString(4, profile.getHobbies());
                stmt.setString(5, profile.getIntroduction());
                stmt.setString(6, profile.getStudentID());
                stmt.executeUpdate();
                stmt.close();
                conn.close();

                request.setAttribute("profile", profile);
                request.setAttribute("Name", name);
                request.setAttribute("Student ID", studentId);
                request.setAttribute("Programme", programme);
                request.setAttribute("Email", email);
                request.setAttribute("Hobbies", hobbies);
                request.setAttribute("Short Self-Introduction", bio);

                request.getRequestDispatcher("/profile.jsp").forward(request, response);

            } else if (studentId != null && !studentId.trim().isEmpty()) {
                // Insert new profile
                ProfileBean profile = new ProfileBean(studentId, name, programme, email, hobbies, bio);

                String sql = "INSERT INTO PROFILE (STUDENTID, NAME, PROGRAMME, EMAIL, HOBBIES, INTRODUCTION) VALUES (?, ?, ?, ?, ?, ?)";
                PreparedStatement stmt = conn.prepareStatement(sql);
                stmt.setString(1, profile.getStudentID());
                stmt.setString(2, profile.getName());
                stmt.setString(3, profile.getProgramme());
                stmt.setString(4, profile.getEmail());
                stmt.setString(5, profile.getHobbies());
                stmt.setString(6, profile.getIntroduction());
                stmt.executeUpdate();

                stmt.close();
                conn.close();

                request.setAttribute("profile", profile);
                request.setAttribute("Name", name);
                request.setAttribute("Student ID", studentId);
                request.setAttribute("Programme", programme);
                request.setAttribute("Email", email);
                request.setAttribute("Hobbies", hobbies);
                request.setAttribute("Short Self-Introduction", bio);

                request.getRequestDispatcher("/profile.jsp").forward(request, response);
            } else {
                // Viea all / search / Filter
                conn.close();
                request.getRequestDispatcher("/viewProfiles.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Database Error: " + e.getMessage() + "</h3><a href='index.html'>Go Back</a>");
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
        processRequest(request, response);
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
