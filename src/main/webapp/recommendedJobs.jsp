
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.List, model.Job" %>

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Job> recommendedJobs =
        (List<Job>) request.getAttribute("recommendedJobs");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Recommended Jobs | CareerPilot AI</title>

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    padding: 35px 7%;
    background: #0b1120;
    color: #ffffff;
    font-family: Arial, sans-serif;
}



.topbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 35px;
}

.topbar h2 {
    margin: 0;
    color: #ffffff;
}

.topbar a {
    color: #c4b5fd;
    text-decoration: none;
}



.hero {
    padding: 30px;
    margin-bottom: 30px;
    border-radius: 16px;
    background: linear-gradient(120deg, #312e81, #4c1d95);
}

.hero h1 {
    margin: 0 0 10px;
}

.hero p {
    margin: 0;
    color: #ddd6fe;
}



.job-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 22px;
}



.job-card {
    padding: 24px;
    border: 1px solid #26334d;
    border-radius: 14px;
    background: #151e31;
    transition: 0.3s;
}

.job-card:hover {
    transform: translateY(-4px);
    border-color: #7c3aed;
}

.job-card h3 {
    margin: 0 0 8px;
    font-size: 20px;
}

.company {
    color: #aab4ca;
    margin-bottom: 20px;
}



.match-section {
    margin-bottom: 22px;
}

.match-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 9px;
    font-size: 14px;
}

.match-header strong {
    color: #4ade80;
    font-size: 16px;
}

.match-bar {
    width: 100%;
    height: 9px;
    background: #334155;
    border-radius: 20px;
    overflow: hidden;
}

.match-progress {
    height: 100%;
    background: linear-gradient(90deg, #7c3aed, #22c55e);
    border-radius: 20px;
}



.details {
    color: #cbd5e1;
    line-height: 1.9;
    font-size: 14px;
}



.apply-btn {
    display: inline-block;
    margin-top: 18px;
    padding: 11px 18px;
    border-radius: 8px;
    background: #7c3aed;
    color: white;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.apply-btn:hover {
    background: #6d28d9;
}



.empty {
    padding: 35px;
    border-radius: 14px;
    background: #151e31;
    color: #aab4ca;
    text-align: center;
}



@media(max-width: 600px) {

    body {
        padding: 25px 5%;
    }

    .topbar {
        gap: 15px;
        flex-wrap: wrap;
    }

    .hero {
        padding: 23px;
    }

}

</style>

</head>

<body>



<div class="topbar">

    <h2>CareerPilot AI</h2>

    <a href="dashboard.jsp">← Back to Dashboard</a>

</div>




<div class="hero">

    <h1>Recommended Jobs ✦</h1>

    <p>
        Discover opportunities that match your technical skills.
    </p>

</div>




<% if (recommendedJobs != null && !recommendedJobs.isEmpty()) { %>

    <div class="job-grid">

    <% for (Job job : recommendedJobs) { %>

        <div class="job-card">

            <h3><%= job.getTitle() %></h3>

            <div class="company">
                <%= job.getCompany() %>
            </div>


           

            <div class="match-section">

                <div class="match-header">

                    <span>Technical Skills Match</span>

                    <strong>
                        <%= job.getMatchPercentage() %>%
                    </strong>

                </div>

                <div class="match-bar">

                    <div class="match-progress"
                         style="width: <%= job.getMatchPercentage() %>%;">
                    </div>

                </div>

            </div>


            

            <div class="details">

                Location: <%= job.getLocation() %><br>

                Job Type: <%= job.getJobType() %><br>

                Experience: <%= job.getExperience() %><br>

                Salary: <%= job.getSalary() %>

            </div>


            

            <a class="apply-btn"
               href="<%= request.getContextPath() %>/jobs">

                View and Apply

            </a>

        </div>

    <% } %>

    </div>

<% } else { %>


    

    <div class="empty">

        <h3>No matching jobs found</h3>

        <p>
            Update your profile skills to discover suitable opportunities.
        </p>

        <a class="apply-btn"
           href="<%= request.getContextPath() %>/profile.jsp">

            Update Skills

        </a>

    </div>

<% } %>


</body>
</html>
