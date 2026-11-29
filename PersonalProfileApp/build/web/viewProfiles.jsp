<%-- 
    Document   : viewProfiles
    Created on : Nov 29, 2026, 12:19:07 PM
    Author     : Admin
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/style.css">
        <title>All Student Profiles</title>
    </head>
    <body>
        <main class="page-wide">
            <div class="card">
                <header class="intro">
                    <h1>All Student Profiles</h1>
                    <p>Directory of registered students</p>
                </header>

                <%
                    String editId = request.getParameter("editId");
                    if (editId != null && !editId.trim().isEmpty()) {
                        String eName = "", eProg = "", eEmail = "", eHobbies = "", eBio = "";
                        try {
                            Connection connEdit = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfilesDB");
                            PreparedStatement stmtEdit = connEdit.prepareStatement("SELECT * FROM PROFILE WHERE STUDENTID = ?");
                            stmtEdit.setString(1, editId);
                            ResultSet rsEdit = stmtEdit.executeQuery();
                            if (rsEdit.next()) {
                                eName = rsEdit.getString("NAME");
                                eProg = rsEdit.getString("PROGRAMME");
                                eEmail = rsEdit.getString("EMAIL");
                                eHobbies = rsEdit.getString("HOBBIES");
                                eBio = rsEdit.getString("INTRODUCTION");
                            }
                            rsEdit.close();
                            stmtEdit.close();
                            connEdit.close();
                        } catch (Exception ex) {
                            out.println("<p style='color:red;'>Error: " + ex.getMessage() + "</p>");
                        }
                %>
                <div style="background-color: #f8fafc; border: 2px solid #2563eb; border-radius: 8px; padding: 20px; margin-bottom: 25px;">
                    <h2 style="margin-bottom: 15px;">Edit Profile: <%= editId %></h2>
                    <form action="profileServlet" method="post">
                        <input type="hidden" name="action" value="update">
                        <div class="row">
                            <div class="form-group">
                                <label>Student ID (Read-Only)</label>
                                <input type="text" name="Student ID" value="<%= editId %>" readonly style="background-color: #e2e8f0;">
                            </div>
                            <div class="form-group">
                                <label>Full Name</label>
                                <input type="text" name="Name" value="<%= eName %>" required>
                            </div>
                        </div>
                        <div class="row">
                            <div class="form-group">
                                <label>Programme</label>
                                <input type="text" name="Programme" value="<%= eProg %>" required>
                            </div>
                            <div class="form-group">
                                <label>Email Address</label>
                                <input type="email" name="Email" value="<%= eEmail %>" required>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Hobbies</label>
                            <input type="text" name="Hobbies" value="<%= eHobbies %>" required>
                        </div>
                        <div class="form-group">
                            <label>Short Self-Introduction</label>
                            <textarea name="Short Self-Introduction" rows="3" required><%= eBio %></textarea>
                        </div>
                        <div class="actions">
                            <button type="submit" class="btn">Save Changes</button>
                            <a href="profileServlet" class="btn" style="background-color: #64748b;">Cancel</a>
                        </div>
                    </form>
                </div>
                <% } %>

                <!-- Option A (Search) & Option D (Filter by Programme & Hobbies) -->
                <form action="profileServlet" method="get" class="field">
                    <div class="row">
                        <div class="field">
                            <label>Search (Student ID / Name)</label>
                            <input type="text" name="search" placeholder="e.g. 2025123456 or Ali..." 
                                   value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                        </div>
                        <div class="field">
                            <label>Filter by Programme</label>
                            <input type="text" name="filterProgramme" placeholder="e.g. CS240..." 
                                   value="<%= request.getParameter("filterProgramme") != null ? request.getParameter("filterProgramme") : "" %>">
                        </div>
                        <div class="field">
                            <label>Filter by Hobbies</label>
                            <input type="text" name="filterHobbies" placeholder="e.g. Coding..." 
                                   value="<%= request.getParameter("filterHobbies") != null ? request.getParameter("filterHobbies") : "" %>">
                        </div>
                    </div>
                    <div class="actions">
                        <button type="submit" class="btn">Search / Filter</button>
                        <a href="profileServlet" class="btn">Reset</a>
                    </div>
                </form>

                <div style="overflow-x: auto;">
                    <table>
                        <thead>
                            <tr>
                                <th>Student ID</th>
                                <th>Full Name</th>
                                <th>Programme</th>
                                <th>Email</th>
                                <th>Hobbies</th>
                                <th>Introduction</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                String searchQuery = request.getParameter("search");
                                String filterProgramme = request.getParameter("filterProgramme");
                                String filterHobbies = request.getParameter("filterHobbies");
                                boolean hasRecords = false;

                                try {
                                    Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfilesDB");

                                    String sql = "SELECT * FROM PROFILE WHERE 1=1";
                                    if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                                        sql += " AND (LOWER(STUDENTID) LIKE ? OR LOWER(NAME) LIKE ?)";
                                    }
                                    if (filterProgramme != null && !filterProgramme.trim().isEmpty()) {
                                        sql += " AND LOWER(PROGRAMME) LIKE ?";
                                    }
                                    if (filterHobbies != null && !filterHobbies.trim().isEmpty()) {
                                        sql += " AND LOWER(HOBBIES) LIKE ?";
                                    }

                                    PreparedStatement stmt = conn.prepareStatement(sql);
                                    int paramIndex = 1;

                                    if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                                        String kw = "%" + searchQuery.trim().toLowerCase() + "%";
                                        stmt.setString(paramIndex++, kw);
                                        stmt.setString(paramIndex++, kw);
                                    }
                                    if (filterProgramme != null && !filterProgramme.trim().isEmpty()) {
                                        stmt.setString(paramIndex++, "%" + filterProgramme.trim().toLowerCase() + "%");
                                    }
                                    if (filterHobbies != null && !filterHobbies.trim().isEmpty()) {
                                        stmt.setString(paramIndex++, "%" + filterHobbies.trim().toLowerCase() + "%");
                                    }

                                    ResultSet rs = stmt.executeQuery();
                                    while (rs.next()) {
                                        hasRecords = true;
                                        String sid = rs.getString("STUDENTID");
                            %>
                            <tr>
                                <td><%= sid %></td>
                                <td><%= rs.getString("NAME") %></td>
                                <td><%= rs.getString("PROGRAMME") %></td>
                                <td><%= rs.getString("EMAIL") %></td>
                                <td><%= rs.getString("HOBBIES") %></td>
                                <td><%= rs.getString("INTRODUCTION") %></td>
                                <td>
                                    <!-- Option B: Edit at the same page-->
                                    <a href="viewProfiles.jsp?editId=<%= sid %>" class="btn" style="padding: 6px 10px; font-size: 0.8rem; margin-bottom: 5px;">Edit</a>
                                    <!-- Option C: Delete -->
                                    <a href="profileServlet?action=delete&id=<%= sid %>" class="btn" style="padding: 6px 10px; font-size: 0.8rem; background-color: #dc2626;"
                                       onclick="return confirm('Delete profile <%= sid %>?');">Delete</a>
                                </td>
                            </tr>
                            <%
                                    }
                                    rs.close();
                                    stmt.close();
                                    conn.close();
                                } catch (Exception e) {
                            %>
                            <tr>
                                <td colspan="7" style="text-align: center; color: red;">Error: <%= e.getMessage() %></td>
                            </tr>
                            <%
                                }
                                if (!hasRecords) {
                            %>
                            <tr>
                                <td colspan="7" style="text-align: center;">No student profiles found.</td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>

                <div class="actions">
                    <a href="index.html" class="btn">&larr; Add New Profile</a>
                </div>
            </div>
        </main>
    </body>
</html>