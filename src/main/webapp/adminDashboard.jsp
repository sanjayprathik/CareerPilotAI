
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("adminLoggedIn") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    model.Admin admin =
        (model.Admin) session.getAttribute("adminLoggedIn");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | CareerPilotAI</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #0b1120;
    color: #f8fafc;
}

.dashboard {
    display: flex;
    min-height: 100vh;
}



.sidebar {
    width: 250px;
    background: #111c32;
    padding: 30px 20px;
    border-right: 1px solid #293952;
}

.logo {
    font-size: 23px;
    font-weight: bold;
    color: #60a5fa;
    margin-bottom: 45px;
}

.admin-info {
    padding: 15px;
    background: #1c2a43;
    border-radius: 12px;
    margin-bottom: 35px;
}

.admin-info h3 {
    font-size: 15px;
    margin-bottom: 5px;
}

.admin-info p {
    font-size: 12px;
    color: #94a3b8;
}

.sidebar a {
    display: block;
    text-decoration: none;
    color: #cbd5e1;
    padding: 14px;
    margin-bottom: 9px;
    border-radius: 9px;
    font-size: 14px;
    transition: 0.3s;
}

.sidebar a:hover,
.sidebar a.active {
    background: #1d4ed8;
    color: white;
}



.main-content {
    flex: 1;
    padding: 35px;
    min-width: 0;
}

.topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    margin-bottom: 35px;
}

.topbar h1 {
    font-size: 27px;
}

.topbar p {
    color: #94a3b8;
    margin-top: 8px;
    font-size: 14px;
}

.admin-badge {
    background: #172c50;
    color: #60a5fa;
    padding: 10px 16px;
    border-radius: 20px;
    font-size: 13px;
}

/* Welcome section */

.welcome-card {
    padding: 30px;
    border-radius: 17px;
    background: linear-gradient(120deg, #1e3a8a, #312e81);
    border: 1px solid #3b4c91;
    margin-bottom: 30px;
}

.welcome-card h2 {
    font-size: 23px;
    margin-bottom: 10px;
}

.welcome-card p {
    color: #dbeafe;
    font-size: 14px;
}



.stats-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
    margin-bottom: 35px;
}

.stat-card {
    background: #172238;
    border: 1px solid #293952;
    border-radius: 15px;
    padding: 24px;
}

.stat-card span {
    color: #94a3b8;
    font-size: 13px;
}

.stat-card h2 {
    font-size: 29px;
    margin-top: 14px;
}

/* Quick actions */

.section-title {
    font-size: 21px;
    margin-bottom: 20px;
}

.actions-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
}

.action-card {
    background: #172238;
    border: 1px solid #293952;
    border-radius: 15px;
    padding: 25px;
    transition: 0.3s;
}

.action-card:hover {
    transform: translateY(-4px);
    border-color: #3b82f6;
}

.action-card h3 {
    margin-bottom: 10px;
    font-size: 17px;
}

.action-card p {
    color: #94a3b8;
    font-size: 13px;
    line-height: 1.6;
}

.action-card a {
    display: inline-block;
    margin-top: 18px;
    text-decoration: none;
    color: #60a5fa;
    font-size: 14px;
    font-weight: bold;
}

@media(max-width: 800px) {
    .sidebar {
        width: 190px;
    }

    .stats-grid {
        grid-template-columns: 1fr;
    }
}

@media(max-width: 600px) {
    .dashboard {
        flex-direction: column;
    }

    .sidebar {
        width: 100%;
    }

    .main-content {
        padding: 22px;
    }

    .actions-grid {
        grid-template-columns: 1fr;
    }
}
</style>
</head>

<body>

<div class="dashboard">

    <aside class="sidebar">

        <div class="logo">CareerPilotAI</div>

        <div class="admin-info">
            <h3><%= admin.getName() %></h3>
            <p>Administrator</p>
        </div>

        <a href="adminDashboard.jsp" class="active">Dashboard</a>
        <a href="adminJobs">Manage Jobs</a>
        <a href="adminApplications">Applications</a>
        <a href="adminUsers">Manage Users</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>

    </aside>

    <main class="main-content">

        <div class="topbar">
            <div>
                <h1>Dashboard Overview</h1>
                <p>Manage your CareerPilotAI platform.</p>
            </div>

            <span class="admin-badge">Admin Panel</span>
        </div>

        <section class="welcome-card">
            <h2>Welcome back, <%= admin.getName() %>!</h2>
            <p>Here's your administration workspace.</p>
        </section>

        <h2 class="section-title">Platform Overview</h2>

        <section class="stats-grid">

            <div class="stat-card">
                <span>Total Jobs</span>
                <h2>${totalJobs}</h2>
            </div>

            <div class="stat-card">
                <span>Total Applications</span>
                <h2>${totalApplications}</h2>
                
            </div>

            <div class="stat-card">
                <span>Registered Users</span>
                <h2>${totalUsers}</h2>
                
            </div>

        </section>

        <h2 class="section-title">Quick Actions</h2>

        <section class="actions-grid">

            <div class="action-card">
                <h3>Manage Jobs</h3>
                <p>Add new jobs, edit existing job details and remove expired listings.</p>
                <a href="adminJobs">Manage Jobs →</a>
            </div>

            <div class="action-card">
                <h3>Applications</h3>
                <p>View candidate applications and update their application status.</p>
                <a href="adminApplications">View Applications →</a>
            </div>

            <div class="action-card">
                <h3>Manage Users</h3>
                <p>View registered candidates and their account information.</p>
                <a href="adminUsers">View Users →</a>
            </div>

            <div class="action-card">
                <h3>Admin Account</h3>
                <p>Manage your administrator session and securely log out.</p>
                <a href="${pageContext.request.contextPath}/logout">Logout →</a>
            </div>

        </section>

    </main>

</div>

</body>
</html>
