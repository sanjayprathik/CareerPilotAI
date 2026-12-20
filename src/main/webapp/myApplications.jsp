
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Job" %>

<%
    List<Job> jobs = (List<Job>) request.getAttribute("jobs");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Applications | CareerPilotAI</title>

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">

<style>


.applications-page {
    min-height: 100vh;
    padding: 40px 6%;
    background: #0b1120;
    color: #f8fafc;
}

.applications-hero {
    padding: 38px;
    margin-bottom: 35px;
    border-radius: 18px;
    background: linear-gradient(120deg, #172554, #1e3a8a, #312e81);
    border: 1px solid #334b85;
}

.applications-hero h1 {
    font-size: 32px;
    margin: 0 0 12px;
    color: #ffffff;
}

.applications-hero p {
    color: #cbd5e1;
    font-size: 15px;
    margin: 0;
}

.applications-heading {
    margin-bottom: 22px;
    font-size: 23px;
    color: #ffffff;
}

.applications-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 22px;
}

.application-card {
    background: #172238;
    border: 1px solid #293952;
    border-radius: 16px;
    padding: 25px;
    transition: 0.3s ease;
}

.application-card:hover {
    transform: translateY(-5px);
    border-color: #5288ff;
    box-shadow: 0 10px 28px rgba(0, 0, 0, 0.25);
}

.application-card h3 {
    color: #ffffff;
    font-size: 20px;
    margin: 0 0 10px;
}

.application-company {
    color: #60a5fa;
    font-size: 15px;
    font-weight: 600;
    margin-bottom: 18px;
}

.application-details {
    display: flex;
    flex-wrap: wrap;
    gap: 9px;
    margin-bottom: 18px;
}

.application-details span {
    background: #263650;
    color: #cbd5e1;
    padding: 7px 11px;
    border-radius: 7px;
    font-size: 12px;
}

.application-salary {
    color: #4ade80;
    font-weight: 600;
    margin-bottom: 18px;
}

.application-description {
    color: #cbd5e1;
    font-size: 14px;
    line-height: 1.7;
    margin-bottom: 15px;
}

.application-requirements {
    color: #94a3b8;
    font-size: 13px;
    line-height: 1.7;
    margin-bottom: 22px;
}

.application-status {
    display: inline-block;
    background: rgba(34, 197, 94, 0.12);
    color: #4ade80;
    border: 1px solid rgba(34, 197, 94, 0.3);
    padding: 8px 15px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 600;
}

.no-applications {
    background: #172238;
    border: 1px solid #293952;
    border-radius: 16px;
    padding: 45px 20px;
    text-align: center;
}

.no-applications h3 {
    color: #ffffff;
    margin-bottom: 10px;
}

.no-applications p {
    color: #94a3b8;
}

@media (max-width: 600px) {
    .applications-page {
        padding: 25px 5%;
    }

    .applications-hero {
        padding: 25px;
    }

    .applications-hero h1 {
        font-size: 25px;
    }
}

.status {
    padding: 6px 14px;
    border-radius: 20px;
    font-size: 13px;
    font-weight: 600;
}

.applied {
    background: #1e3a5f;
    color: #60a5fa;
}

.shortlisted {
    background: #14532d;
    color: #4ade80;
}

.rejected {
    background: #7f1d1d;
    color: #fca5a5;
}
</style>
</head>

<body>

<main class="applications-page">

    <section class="applications-hero">
        <h1>My Applications</h1>
        <p>Track your job applications and stay updated on your career journey.</p>
    </section>

    <section>
        <h2 class="applications-heading">Your Applied Jobs</h2>

        <% if (jobs == null || jobs.isEmpty()) { %>

            <div class="no-applications">
                <h3>No Applications Yet</h3>
                <p>You haven't applied for any jobs. Explore available opportunities and apply for your next role.</p>
            </div>

        <% } else { %>

            <div class="applications-grid">

                <% for (Job job : jobs) { %>

                    <div class="application-card">

                        <h3><%= job.getTitle() %></h3>

                        <p class="application-company">
                            <%= job.getCompany() %>
                        </p>

                        <div class="application-details">
                            <span><%= job.getLocation() %></span>
                            <span><%= job.getJobType() %></span>
                            <span><%= job.getExperience() %></span>
                        </div>

                        <p class="application-salary">
                            <%= job.getSalary() %>
                        </p>

                        <p class="application-description">
                            <%= job.getDescription() %>
                        </p>

                        <p class="application-requirements">
                            <strong>Requirements:</strong><br>
                            <%= job.getRequirements() %>
                        </p>

                        <span class="status
    <%= job.getApplicationStatus().equals("Shortlisted") ? "shortlisted" :
        job.getApplicationStatus().equals("Rejected") ? "rejected" : "applied" %>">

    <%= job.getApplicationStatus() %>

</span>

                    </div>

                <% } %>

            </div>

        <% } %>

    </section>

</main>

</body>
</html>

