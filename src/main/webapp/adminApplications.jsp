
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.sql.Timestamp" %>

<%
if (session.getAttribute("adminLoggedIn") == null) {
    response.sendRedirect("adminLogin.jsp");
    return;
}

List<Map<String, Object>> applications =
    (List<Map<String, Object>>) request.getAttribute("applications");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Applications | CareerPilotAI</title>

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
    max-width: 1250px;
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
    padding: 12px 18px;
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
    color: #60a5fa;
    font-size: 30px;
    margin-top: 10px;
}

.table-container {
    background: #17243a;
    border: 1px solid #263b5c;
    border-radius: 14px;
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 850px;
}

th, td {
    padding: 18px;
    text-align: left;
    border-bottom: 1px solid #2b3c55;
}

th {
    background: #1e3150;
    color: #93c5fd;
    font-size: 14px;
}

td {
    color: #cbd5e1;
    font-size: 14px;
}

.applicant {
    color: white;
    font-weight: bold;
}

.email {
    color: #60a5fa;
    margin-top: 6px;
}

.status {
    display: inline-block;
    padding: 7px 12px;
    border-radius: 20px;
    background: #164e63;
    color: #67e8f9;
    font-size: 12px;
    font-weight: bold;
}

.empty {
    padding: 45px;
    text-align: center;
    color: #94a3b8;
}

tr:last-child td {
    border-bottom: none;
}

@media(max-width: 650px) {
    body {
        padding: 18px;
    }

    .header {
        flex-direction: column;
        align-items: flex-start;
    }
}
</style>
</head>

<body>

<div class="container">

    <div class="header">
        <div>
            <h1>Manage Applications</h1>
            <p>View all candidate job applications</p>
        </div>

        <a class="back-btn"
           href="${pageContext.request.contextPath}/adminDashboard">
           Back to Dashboard
        </a>
    </div>

    <div class="stats">
        <p>Total Applications</p>
        <h2><%= applications != null ? applications.size() : 0 %></h2>
    </div>

    <div class="table-container">

        <% if (applications != null && !applications.isEmpty()) { %>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Applicant</th>
                    <th>Job Details</th>
                    <th>Applied Date</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>

            <% for (Map<String, Object> app : applications) { %>

                <tr>
                    <td><%= app.get("id") %></td>

                    <td>
                        <div class="applicant">
                            <%= app.get("name") %>
                        </div>
                        <div class="email">
                            <%= app.get("email") %>
                        </div>
                    </td>

                    <td>
                        <strong><%= app.get("title") %></strong>
                        <br><br>
                        <%= app.get("company") %>
                    </td>

                    <td>
                        <%
                        Timestamp appliedAt =
                            (Timestamp) app.get("appliedAt");

                        out.print(appliedAt != null
                            ? appliedAt.toString()
                            : "N/A");
                        %>
                    </td>

                    <td>
    <form action="${pageContext.request.contextPath}/updateApplicationStatus"
          method="post">

        <input type="hidden"
               name="applicationId"
               value="<%= app.get("id") %>">

        <select name="status"
                style="padding:9px; border-radius:7px;
                       background:#1e3150; color:white;
                       border:1px solid #475569;">

            <option value="Applied"
                <%= "Applied".equals(app.get("status")) ? "selected" : "" %>>
                Applied
            </option>

            <option value="Shortlisted"
                <%= "Shortlisted".equals(app.get("status")) ? "selected" : "" %>>
                Shortlisted
            </option>

            <option value="Rejected"
                <%= "Rejected".equals(app.get("status")) ? "selected" : "" %>>
                Rejected
            </option>

        </select>

        <button type="submit"
                style="padding:9px 12px; margin-top:8px;
                       background:#2563eb; color:white;
                       border:0; border-radius:7px;
                       cursor:pointer;">
            Update
        </button>

    </form>
</td>
                </tr>

            <% } %>

            </tbody>
        </table>

        <% } else { %>

            <div class="empty">
                <h3>No Applications Found</h3>
                <p>Candidate applications will appear here.</p>
            </div>

        <% } %>

    </div>

</div>

</body>
</html>
