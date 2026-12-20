
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="model.User" %>

<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");

    if (loggedInUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>CareerPilot AI | Dashboard</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background: #0b1120;
    color: #f1f5f9;
    font-family: Arial, sans-serif;
}

.dashboard-layout {
    display: flex;
    min-height: 100vh;
}

/* Sidebar */

.sidebar {
    width: 260px;
    min-width: 260px;
    height: 100vh;
    position: fixed;
    top: 0;
    left: 0;
    background: #111a2d;
    border-right: 1px solid #26334d;
    padding: 28px 18px;
    display: flex;
    flex-direction: column;
}

.brand {
    display: flex;
    align-items: center;
    gap: 12px;
    text-decoration: none;
    color: white;
    font-size: 22px;
    font-weight: bold;
    padding: 5px 8px 35px;
}

.brand-icon {
    width: 39px;
    height: 39px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 11px;
    background: linear-gradient(135deg, #7c3aed, #2563eb);
    font-size: 22px;
}

.brand span:last-child {
    color: #a78bfa;
}

.sidebar-heading {
    color: #64748b;
    font-size: 11px;
    font-weight: bold;
    letter-spacing: 1.5px;
    padding: 0 12px;
    margin-bottom: 13px;
}

.sidebar-nav {
    display: flex;
    flex-direction: column;
    gap: 7px;
}

.sidebar-nav a {
    display: flex;
    align-items: center;
    gap: 13px;
    padding: 13px 14px;
    border-radius: 9px;
    color: #aab7cc;
    text-decoration: none;
    font-size: 14px;
    transition: 0.2s;
}

.sidebar-nav a:hover {
    background: #202c43;
    color: white;
}

.sidebar-nav a.active {
    background: #312e81;
    color: white;
    border: 1px solid #5145a8;
}

.menu-icon {
    width: 22px;
    text-align: center;
    font-size: 17px;
}

.sidebar-bottom {
    margin-top: auto;
    border-top: 1px solid #26334d;
    padding-top: 18px;
}

.sidebar-bottom a {
    display: block;
    padding: 12px 14px;
    border-radius: 9px;
    color: #fca5a5;
    text-decoration: none;
    font-size: 14px;
}

.sidebar-bottom a:hover {
    background: #35202c;
}

/* Main Content */

.main-content {
    margin-left: 260px;
    width: calc(100% - 260px);
    padding: 35px 45px;
}

.topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 35px;
}

.topbar h2 {
    font-size: 23px;
}

.topbar p {
    color: #94a3b8;
    font-size: 13px;
    margin-top: 6px;
}

.user-badge {
    background: #202c43;
    border: 1px solid #334155;
    border-radius: 25px;
    padding: 10px 16px;
    color: #c4b5fd;
    font-size: 13px;
}

/* Hero Section */

.hero-section {
    padding: 38px;
    min-height: 235px;
    border-radius: 18px;
    background: linear-gradient(120deg, #312e81, #1e40af);
    border: 1px solid #5145a8;
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 42px;
    overflow: hidden;
}

.eyebrow {
    color: #c4b5fd;
    font-size: 12px;
    font-weight: bold;
    letter-spacing: 2px;
    margin-bottom: 18px;
}

.hero-section h1 {
    font-size: 34px;
    margin-bottom: 14px;
}

.hero-description {
    color: #dbeafe;
    font-size: 15px;
    line-height: 1.7;
}

.hero-icon {
    font-size: 85px;
    color: #c4b5fd;
    padding-right: 25px;
}

/* Overview */

.section-heading {
    margin-bottom: 22px;
}

.section-heading h2 {
    font-size: 24px;
    margin-bottom: 8px;
}

.section-heading p {
    color: #94a3b8;
    font-size: 14px;
}

/* Dashboard Cards */

.dashboard-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 22px;
}

.dash-card {
    background: #151e31;
    border: 1px solid #26334d;
    border-radius: 16px;
    padding: 26px;
    min-width: 0;
    transition: 0.2s;
}

.dash-card:hover {
    border-color: #6d5ce7;
    transform: translateY(-3px);
}

.card-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 23px;
}

.card-icon {
    width: 52px;
    height: 52px;
    display: flex;
    justify-content: center;
    align-items: center;
    border-radius: 13px;
    background: #312e81;
    font-size: 25px;
}

.card-tag {
    color: #c4b5fd;
    font-size: 11px;
    font-weight: bold;
    letter-spacing: 1.5px;
}

.dash-card h3 {
    font-size: 20px;
    margin-bottom: 23px;
}

.info-row {
    display: flex;
    flex-direction: column;
    gap: 7px;
    padding: 13px 0;
    border-bottom: 1px solid #29364d;
}

.info-row span {
    color: #94a3b8;
    font-size: 12px;
}

.info-row strong {
    color: #f1f5f9;
    font-size: 14px;
    overflow-wrap: anywhere;
    font-weight: 500;
}

.card-link {
    display: inline-block;
    margin-top: 22px;
    color: #a78bfa;
    text-decoration: none;
    font-size: 14px;
    font-weight: bold;
}

.card-link:hover {
    color: #c4b5fd;
}

/* Resume */

.resume-status {
    display: flex;
    align-items: center;
    gap: 9px;
    color: #4ade80;
    font-size: 14px;
    margin-bottom: 18px;
}

.status-dot {
    width: 9px;
    height: 9px;
    background: #22c55e;
    border-radius: 50%;
}

.resume-filename {
    padding: 15px;
    border: 1px solid #334155;
    border-radius: 9px;
    color: #cbd5e1;
    background: #101a2c;
    font-size: 13px;
    overflow-wrap: anywhere;
    margin-bottom: 20px;
}

.resume-actions {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
}

.resume-actions a,
.primary-btn {
    display: inline-block;
    padding: 11px 16px;
    border-radius: 8px;
    background: #312e81;
    color: white;
    text-decoration: none;
    font-size: 13px;
    font-weight: bold;
}

.resume-actions a:hover,
.primary-btn:hover {
    background: #5145a8;
}

.empty-resume {
    color: #94a3b8;
    line-height: 1.7;
    margin-bottom: 20px;
}

/* Bottom Banner */

.bottom-banner {
    margin-top: 28px;
    padding: 25px 28px;
    border-radius: 14px;
    border: 1px solid #334155;
    background: #151e31;
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.bottom-banner h3 {
    font-size: 18px;
    margin-bottom: 8px;
}

.bottom-banner p {
    color: #94a3b8;
    font-size: 13px;
}

.bottom-banner span {
    color: #a78bfa;
    font-size: 35px;
}

/* Footer */

.dash-footer {
    text-align: center;
    color: #64748b;
    font-size: 12px;
    padding: 28px 10px;
}

/* Responsive */

@media (max-width: 1000px) {
    .sidebar {
        width: 220px;
        min-width: 220px;
    }

    .main-content {
        margin-left: 220px;
        width: calc(100% - 220px);
        padding: 28px;
    }

    .dashboard-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 650px) {
    .dashboard-layout {
        display: block;
    }

    .sidebar {
        position: relative;
        width: 100%;
        min-width: 0;
        height: auto;
    }

    .sidebar-nav {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .sidebar-bottom {
        margin-top: 18px;
    }

    .main-content {
        margin-left: 0;
        width: 100%;
        padding: 22px 16px;
    }

    .topbar {
        align-items: flex-start;
        gap: 12px;
        flex-direction: column;
    }

    .hero-section {
        padding: 25px;
    }

    .hero-section h1 {
        font-size: 25px;
    }

    .hero-icon {
        font-size: 45px;
        padding: 0;
    }

    .dash-card {
        padding: 21px;
    }
}
</style>

</head>

<body>

<div class="dashboard-layout">

   

    <aside class="sidebar">

        <a href="<%= contextPath %>/dashboard.jsp" class="brand">
            <span class="brand-icon">C</span>
            <span>CareerPilot<span>AI</span></span>
        </a>

        <p class="sidebar-heading">WORKSPACE</p>

        <nav class="sidebar-nav">

            <a href="<%= contextPath %>/dashboard.jsp" class="active">
                <span class="menu-icon">⌂</span>
                Dashboard
            </a>

            <a href="<%= contextPath %>/profile.jsp">
                <span class="menu-icon">👤</span>
                My Profile
            </a>

            <a href="<%= contextPath %>/resume.jsp">
                <span class="menu-icon">📄</span>
                My Resume
            </a>

            <a href="<%= contextPath %>/jobs">
                <span class="menu-icon">💼</span>
                Browse Jobs
            </a>

            <a href="<%= contextPath %>/recommendedJobs">
                <span class="menu-icon">✦</span>
                Recommended Jobs
            </a>

            <a href="<%= contextPath %>/myApplications">
                <span class="menu-icon">📋</span>
                My Applications
            </a>

        </nav>

        <div class="sidebar-bottom">
            <a href="<%= contextPath %>/logout">
                ↪ Logout
            </a>
        </div>

    </aside>


   

    <main class="main-content">

        <div class="topbar">
            <div>
                <h2>Dashboard</h2>
                <p>Your personal career workspace</p>
            </div>

            <div class="user-badge">
                Welcome, <%= loggedInUser.getName() %>
            </div>
        </div>


       

        <section class="hero-section">

            <div>
                <p class="eyebrow">YOUR CAREER WORKSPACE</p>

                <h1>Welcome back, <%= loggedInUser.getName() %>!</h1>

                <p class="hero-description">
                    Build your future. Discover opportunities.
                    Take the next step in your career.
                </p>
            </div>

            <div class="hero-icon">✦</div>

        </section>


       

        <section class="section-heading">
            <h2>Your Overview</h2>
            <p>Manage your career profile and resume.</p>
        </section>


        <section class="dashboard-grid">


            

            <div class="dash-card profile-card">

                <div class="card-top">
                    <div class="card-icon">👤</div>
                    <span class="card-tag">PROFILE</span>
                </div>

                <h3>Personal Information</h3>

                <div class="info-row">
                    <span>Full Name</span>
                    <strong><%= loggedInUser.getName() %></strong>
                </div>

                <div class="info-row">
                    <span>Email Address</span>
                    <strong><%= loggedInUser.getEmail() %></strong>
                </div>

                <div class="info-row">
                    <span>Qualification</span>
                    <strong><%= loggedInUser.getQualification() %></strong>
                </div>

                <div class="info-row">
                    <span>Skills</span>
                    <strong><%= loggedInUser.getSkills() %></strong>
                </div>

                <a href="<%= contextPath %>/profile.jsp" class="card-link">
                    Edit Profile →
                </a>

            </div>


           

            <div class="dash-card resume-card">

                <div class="card-top">
                    <div class="card-icon">📄</div>
                    <span class="card-tag">RESUME</span>
                </div>

                <h3>My Resume</h3>

                <% if (loggedInUser.getResume() != null &&
                       !loggedInUser.getResume().isEmpty()) { %>

                    <div class="resume-status">
                        <span class="status-dot"></span>
                        Resume uploaded
                    </div>

                    <p class="resume-filename">
                        <%= loggedInUser.getResume() %>
                    </p>

                    <div class="resume-actions">

                        <a target="_blank"
                           href="<%= contextPath %>/uploads/<%= java.net.URLEncoder.encode(loggedInUser.getResume(), "UTF-8") %>">
                            View Resume
                        </a>

                        <a download
                           href="<%= contextPath %>/uploads/<%= java.net.URLEncoder.encode(loggedInUser.getResume(), "UTF-8") %>">
                            Download
                        </a>

                    </div>

                <% } else { %>

                    <p class="empty-resume">
                        You haven't uploaded your resume yet.
                    </p>

                    <a href="<%= contextPath %>/resume.jsp"
                       class="primary-btn">
                        Upload Resume
                    </a>

                <% } %>

            </div>

        </section>


       

        <section class="bottom-banner">

            <div>
                <h3>Your next opportunity starts here.</h3>
                <p>Keep your profile updated and stay career-ready.</p>
            </div>

            <span>✦</span>

        </section>


        <footer class="dash-footer">
            © 2026 CareerPilot AI. All rights reserved.
        </footer>

    </main>

</div>

</body>
</html>
