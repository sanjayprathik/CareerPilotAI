
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="model.Job" %>

<%
    if (session.getAttribute("adminLoggedIn") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    List<Job> jobs = (List<Job>) request.getAttribute("jobs");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage Jobs | CareerPilot AI</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #0b1120;
    color: #ffffff;
    min-height: 100vh;
    padding: 35px;
}



.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 35px;
    flex-wrap: wrap;
    gap: 18px;
}

.header h1 {
    font-size: 29px;
    font-weight: 700;
}

.header p {
    color: #94a3b8;
    margin-top: 8px;
    font-size: 14px;
}

.header-actions {
    display: flex;
    gap: 12px;
    flex-wrap: wrap;
}

.header-actions a {
    text-decoration: none;
    padding: 12px 18px;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    transition: 0.3s;
}

.dashboard-btn {
    background: #263550;
    color: white;
}

.add-btn {
    background: linear-gradient(135deg, #2563eb, #4f46e5);
    color: white;
}

.header-actions a:hover {
    opacity: 0.85;
    transform: translateY(-2px);
}



.stats {
    display: flex;
    gap: 18px;
    margin-bottom: 30px;
}

.stat-card {
    background: #151f33;
    border: 1px solid #263550;
    padding: 22px;
    border-radius: 12px;
    min-width: 200px;
}

.stat-card p {
    color: #94a3b8;
    font-size: 14px;
    margin-bottom: 12px;
}

.stat-card h2 {
    font-size: 28px;
    color: #60a5fa;
}



.section-title {
    font-size: 20px;
    margin-bottom: 20px;
}



.jobs-container {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 20px;
}

.job-card {
    background: #151f33;
    border: 1px solid #263550;
    padding: 24px;
    border-radius: 13px;
    transition: 0.3s;
}

.job-card:hover {
    border-color: #3b82f6;
    transform: translateY(-3px);
}

.job-card h2 {
    font-size: 20px;
    color: #60a5fa;
    margin-bottom: 12px;
}

.company {
    color: #ffffff;
    font-weight: 600;
    margin-bottom: 15px;
}

.job-info {
    color: #94a3b8;
    font-size: 14px;
    margin: 9px 0;
    line-height: 1.5;
}

.description {
    color: #cbd5e1;
    font-size: 14px;
    line-height: 1.6;
    margin-top: 14px;
    overflow-wrap: anywhere;
}



.empty {
    background: #151f33;
    border: 1px dashed #334155;
    border-radius: 12px;
    padding: 45px 20px;
    text-align: center;
}

.empty h2 {
    font-size: 20px;
    margin-bottom: 10px;
}

.empty p {
    color: #94a3b8;
    font-size: 14px;
}



@media(max-width: 600px) {

    body {
        padding: 20px;
    }

    .header {
        align-items: flex-start;
        flex-direction: column;
    }

    .stats {
        flex-direction: column;
    }

    .stat-card {
        width: 100%;
    }

    .header-actions {
        width: 100%;
    }

    .header-actions a {
        text-align: center;
        flex: 1;
    }
}

</style>

</head>

<body>


<div class="header">

    <div>
        <h1>Manage Jobs</h1>
        <p>Manage and monitor all job opportunities.</p>
    </div>

    <div class="header-actions">

        <a href="${pageContext.request.contextPath}/adminDashboard"
           class="dashboard-btn">
            Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/addJob.jsp"
           class="add-btn">
            + Add New Job
        </a>

    </div>

</div>


<div class="stats">

    <div class="stat-card">

        <p>Total Published Jobs</p>

        <h2><%= jobs != null ? jobs.size() : 0 %></h2>

    </div>

</div>



<h2 class="section-title">Available Jobs</h2>


<div class="jobs-container">

<%
    if (jobs != null && !jobs.isEmpty()) {

        for (Job job : jobs) {
%>

    <div class="job-card">

    <div class="job-details">
    
    <h2><%= job.getTitle() %></h2>

        <p class="company">
            <%= job.getCompany() %>
        </p>

        <p class="job-info">
            Location: <%= job.getLocation() %>
        </p>

        <p class="job-info">
            Job Type: <%= job.getJobType() %>
        </p>

        <p class="job-info">
            Experience: <%= job.getExperience() %>
        </p>

        <p class="job-info">
            Salary: <%= job.getSalary() %>
        </p>

        <p class="description">
            <%= job.getDescription() %>
        </p>
        
    </div>

    <div class="job-actions">
    
    <div style="display:flex; gap:12px; margin-top:20px;">

 
    <a href="${pageContext.request.contextPath}/editJob?id=<%= job.getId() %>"
       style="
           padding:10px 20px;
           background:#2563eb;
           color:white;
           text-decoration:none;
           border-radius:7px;
           font-size:14px;
           font-weight:bold;
       ">
       Edit Job
       </a>
       
       <form action="${pageContext.request.contextPath}/deleteJob"
          method="post"
          onsubmit="return confirm('Are you sure you want to delete this job?');">

        <input type="hidden" name="id"
               value="<%= job.getId() %>">

        <button type="submit"
                style="
                    padding:10px 20px;
                    background:#dc2626;
                    color:white;
                    border:0;
                    border-radius:7px;
                    font-size:14px;
                    font-weight:bold;
                    cursor:pointer;
                ">
            Delete Job
        </button>

    </form>
        
    </div>

</div>
    
   
</div>
    

</div>
    

<%
        }

    } else {
%>

    <div class="empty">

        <h2>No Jobs Available</h2>

        <p>
            You haven't published any jobs yet.
            Click Add New Job to create your first opportunity.
        </p>

    </div>

<%
    }
%>

</div>

</body>
</html>

