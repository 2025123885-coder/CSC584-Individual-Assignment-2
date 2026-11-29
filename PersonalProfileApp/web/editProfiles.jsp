<%-- 
    Document   : editProfiles
    Created on : Nov 29, 2026, 3:15:52 PM
    Author     : Admin
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/style.css">
        <title>Edit Student Profile</title>
    </head>
    <body>
        <%
            String id = request.getParameter("id");
            String name = "", programme = "", email = "", hobbies = "", bio = "";

            try {
                Class.forName("org.apache.derby.jdbc.ClientDriver");
                Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfilesDB", "app", "app");
                PreparedStatement stmt = conn.prepareStatement("SELECT * FROM PROFILE WHERE STUDENTID = ?");
                stmt.setString(1, id);
                ResultSet rs = stmt.executeQuery();
                if (rs.next()) {
                    name = rs.getString("NAME");
                    programme = rs.getString("PROGRAMME");
                    email = rs.getString("EMAIL");
                    hobbies = rs.getString("HOBBIES");
                    bio = rs.getString("INTRODUCTION");
                }
                rs.close();
                stmt.close();
                conn.close();
            } catch (Exception e) {
                out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
            }
        %>
        <main class="page">
            <div class="card">
                <header class="intro">
                    <h2>Edit Student Profile</h2>
                    <p>Update details for Student ID: <strong><%= id %></strong></p>
                </header>

                <form action="profileServlet" method="post">
                    <input type="hidden" name="action" value="update">

                    <div class="form-group">
                        <label for="studentId">Student ID (Read-Only)</label>
                        <input type="text" id="studentId" name="Student ID" value="<%= id %>" readonly style="background-color: #e2e8f0;">
                    </div>

                    <div class="form-group">
                        <label for="fullName">Full Name</label>
                        <input type="text" id="fullName" name="Name" value="<%= name %>" required>
                    </div>

                    <div class="form-group">
                        <label for="programme">Programme</label>
                        <input type="text" id="programme" name="Programme" value="<%= programme %>" required>
                    </div>

                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <input type="email" id="email" name="Email" value="<%= email %>" required>
                    </div>

                    <div class="form-group">
                        <label for="hobbies">Hobbies</label>
                        <input type="text" id="hobbies" name="Hobbies" value="<%= hobbies %>" required>
                    </div>

                    <div class="form-group">
                        <label for="bio">Short Self-Introduction</label>
                        <textarea id="bio" name="Short Self-Introduction" rows="4" required><%= bio %></textarea>
                    </div>

                    <div class="actions">
                        <button type="submit" class="btn">Save Changes</button>
                        <a href="profileServlet" class="btn" style="background-color: #64748b;">Cancel</a>
                    </div>
                </form>
            </div>
        </main>
    </body>
</html>
