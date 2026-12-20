
<%@ page import="java.util.List" %>
<%@ page import="model.User" %>

<%
if (session.getAttribute("adminLoggedIn") == null) {
    response.sendRedirect("adminLogin.jsp");
    return;
}

List<User> users = (List<User>) request.getAttribute("users");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Users | CareerPilotAI</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #0b1220;
    color: #f1f5f9;
    padding: 35px;
}

.container {
    max-width: 1200px;
    margin: auto;
}

.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
    gap: 15px;
}

.header h1 {
    font-size: 28px;
}

.header p {
    color: #94a3b8;
    margin-top: 8px;
}

.back-btn {
    background: #2563eb;
    color: white;
    padding: 11px 18px;
    border-radius: 8px;
    text-decoration: none;
}

.stats {
    background: #17243a;
    border: 1px solid #263b5c;
    padding: 22px;
    border-radius: 12px;
    margin-bottom: 25px;
}

.stats h2 {
    font-size: 30px;
    margin-top: 10px;
    color: #60a5fa;
}

.user-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 20px;
}

.user-card {
    background: #17243a;
    border: 1px solid #263b5c;
    padding: 24px;
    border-radius: 14px;
}

.user-card h3 {
    font-size: 20px;
    margin-bottom: 8px;
}

.email {
    color: #60a5fa;
    margin-bottom: 20px;
    overflow-wrap: anywhere;
}

.info {
    margin-bottom: 14px;
    line-height: 1.6;
    color: #cbd5e1;
}

.info strong {
    color: #fff;
}

.resume {
    display: inline-block;
    margin-top: 10px;
    padding: 9px 15px;
    border-radius: 7px;
    background: #166534;
    color: white;
    text-decoration: none;
    font-size: 13px;
}

.no-resume {
    color: #fbbf24;
    font-size: 13px;
}

.empty {
    background: #17243a;
    padding: 45px;
    border-radius: 12px;
    text-align: center;
    color: #94a3b8;
    grid-column: 1 / -1;
}

@media(max-width: 600px) {
    body {
        padding: 18px;
    }

    .header {
        align-items: flex-start;
        flex-direction: column;
    }
}
</style>
</head>

<body>

<div class="container">

    <div class="header">
        <div>
            <h1>Manage Users</h1>
            <p>View and manage registered candidates</p>
        </div>

        <a class="back-btn"
           href="${pageContext.request.contextPath}/adminDashboard">
           Back to Dashboard
        </a>
    </div>

    <div class="stats">
        <p>Total Registered Users</p>
        <h2><%= users != null ? users.size() : 0 %></h2>
    </div>

    <div class="user-grid">

        <%
        if (users != null && !users.isEmpty()) {
            for (User user : users) {
        %>

        <div class="user-card">

            <h3><%= user.getName() %></h3>

            <div class="email">
                <%= user.getEmail() %>
            </div>

            <div class="info">
                <strong>Qualification:</strong><br>
                <%= user.getQualification() != null
                    ? user.getQualification() : "Not provided" %>
            </div>

            <div class="info">
                <strong>Skills:</strong><br>
                <%= user.getSkills() != null
                    ? user.getSkills() : "Not provided" %>
            </div>

            <%
            if (user.getResume() != null &&
                !user.getResume().trim().isEmpty()) {
            %>

                <span class="resume">Resume Uploaded</span>

            <%
            } else {
            %>

                <span class="no-resume">Resume Not Uploaded</span>

            <%
            }
            %>

        </div>

        <%
            }
        } else {
        %>

        <div class="empty">
            <h3>No Users Found</h3>
            <p>Registered users will appear here.</p>
        </div>

        <%
        }
        %>

    </div>

</div>

</body>
</html>
