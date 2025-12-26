<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Student Profiles</title>
    <link rel="stylesheet" type="text/css" href="resources/css/style.css">
</head>

<body class="bg">

<div class="card-large">
    <h1 class="title-main">All Student Profiles</h1>

    <form method="get" class="search-bar">
    <input 
        type="text" 
        name="search" 
        class="search-input"
        placeholder="Search by Student ID or Name"
        value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>"
    >

    <div class="search-buttons">
        <button type="submit" class="btn-main">Search</button>
        <a href="viewProfiles.jsp" class="btn-secondary">Reset</a>
    </div>
</form>


    <br>

    <%
        String search = request.getParameter("search");
        boolean found = false;

        Class.forName("org.apache.derby.jdbc.ClientDriver");
Connection conn = DriverManager.getConnection(
    "jdbc:derby://localhost:1527/student_profiles",
    "app",
    "app"
);


        String sql;
        PreparedStatement ps;

        if (search != null && !search.trim().isEmpty()) {
            sql = "SELECT * FROM profile WHERE student_id LIKE ? OR name LIKE ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + search + "%");
            ps.setString(2, "%" + search + "%");
        } else {
            sql = "SELECT * FROM profile";
            ps = conn.prepareStatement(sql);
        }

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            found = true;
    %>

    <div class="card-profile">
        <div class="profile-frame">
            <p><strong>Name:</strong> <%= rs.getString("name") %></p>
            <p><strong>Student ID:</strong> <%= rs.getString("student_id") %></p>
            <p><strong>Program:</strong> <%= rs.getString("program") %></p>
            <p><strong>Email:</strong> <%= rs.getString("email") %></p>
            <p><strong>Hobbies:</strong> <%= rs.getString("hobbies") %></p>

            <p><strong>Self Introduction:</strong></p>
            <div class="about-box">
                <%= rs.getString("self_intro") %>
            </div>
        </div>
    </div>

    <br>

    <%
        }

        if (!found) {
    %>
        
        <div class="card-profile">
            <p style="color:red; font-weight:bold; text-align:center;">
                No profile found. Please enter a valid Student ID or Name.
            </p>
        </div>
    <%
        }

        conn.close();
    %>

    <a href="index.html" class="btn-secondary">Back to Home</a>

</div>

</body>
</html>
