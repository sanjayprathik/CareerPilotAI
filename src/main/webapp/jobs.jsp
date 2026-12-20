
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Job" %>
<%@ page import="model.User" %>

<%
    User user = (User) session.getAttribute("loggedInUser");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Job> jobs = (List<Job>) request.getAttribute("jobs");

    String keyword = (String) request.getAttribute("keyword");
    String location = (String) request.getAttribute("location");
    String jobType = (String) request.getAttribute("jobType");
    String experience = (String) request.getAttribute("experience");

    if (keyword == null) keyword = "";
    if (location == null) location = "";
    if (jobType == null) jobType = "";
    if (experience == null) experience = "";
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Browse Jobs | CareerPilotAI</title>

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/style.css">

<style>



.dashboard-page {
    background: #0b1120 !important;
    color: #f8fafc;
}

.dash-container {
    max-width: 1250px;
    width: 90%;
    margin: 35px auto;
}



.hero-section {
    padding: 38px;
    margin-bottom: 30px;
    border-radius: 20px;
    background: linear-gradient(120deg, #312e81, #172554);
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 25px;
}

.hero-section h1 {
    font-size: 34px;
    margin: 0 0 12px;
    color: #ffffff;
}

.hero-section p {
    color: #cbd5e1;
    margin: 0;
    font-size: 16px;
}



.search-section {
    background: #151e31;
    border: 1px solid #293650;
    padding: 30px;
    margin-bottom: 38px;
    border-radius: 18px;
    box-shadow: 0 12px 30px rgba(0,0,0,0.18);
}

.search-section h2 {
    color: #ffffff;
    font-size: 25px;
    margin: 0 0 8px;
}

.search-section > p {
    color: #94a3b8;
    margin: 0 0 25px;
}

.search-form {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 15px;
}

.search-form input,
.search-form select {
    width: 100%;
    min-width: 0;
    height: 48px;
    padding: 0 14px;
    border: 1px solid #334155;
    border-radius: 9px;
    background: #0b1120;
    color: #f8fafc;
    font-size: 14px;
    outline: none;
}

.search-form input:focus,
.search-form select:focus {
    border-color: #818cf8;
    box-shadow: 0 0 0 3px rgba(99,102,241,0.15);
}

.search-form select option {
    background: #151e31;
    color: white;
}

.search-btn,
.clear-btn {
    height: 48px;
    border: none;
    border-radius: 9px;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 14px;
    font-weight: 700;
    cursor: pointer;
    text-decoration: none;
    transition: 0.2s;
}

.search-btn {
    background: linear-gradient(120deg, #6366f1, #7c3aed);
    color: white;
}

.search-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(99,102,241,0.25);
}

.clear-btn {
    background: #26334d;
    color: #c7d2fe;
}

.clear-btn:hover {
    background: #334155;
}



.jobs-section {
    margin-top: 25px;
}

.jobs-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 22px;
}

.jobs-heading h2 {
    color: #f8fafc;
    font-size: 27px;
    margin: 0;
}

.job-count {
    color: #a5b4fc;
    font-size: 14px;
}



.jobs-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 22px;
}

.job-card {
    background: #151e31 !important;
    border: 1px solid #293650;
    border-radius: 16px;
    padding: 25px !important;
    color: #e2e8f0;
    transition: 0.25s;
    box-shadow: 0 8px 22px rgba(0,0,0,0.12);
    min-width: 0;
}

.job-card:hover {
    transform: translateY(-4px);
    border-color: #6366f1;
    box-shadow: 0 12px 28px rgba(0,0,0,0.25);
}

.job-card h3 {
    color: #ffffff;
    font-size: 21px;
    margin: 0 0 8px;
}

.job-company {
    color: #a5b4fc !important;
    font-size: 15px;
    font-weight: 600;
    margin: 0 0 18px;
}

.job-meta {
    display: flex;
    flex-wrap: wrap;
    gap: 9px;
    margin-bottom: 18px;
}

.job-meta span {
    background: #26334d;
    color: #cbd5e1;
    padding: 7px 11px;
    border-radius: 7px;
    font-size: 12px;
}

.job-salary {
    color: #86efac !important;
    font-size: 17px;
    font-weight: 700;
    margin: 0 0 15px;
}

.job-description {
    color: #cbd5e1;
    font-size: 14px;
    line-height: 1.7;
    margin-bottom: 15px;
}

.job-requirements {
    color: #94a3b8;
    font-size: 13px;
    line-height: 1.7;
    margin-bottom: 20px;
}

.job-requirements strong {
    color: #e2e8f0;
}

.apply-btn {
    width: 100%;
    padding: 13px;
    border: none;
    border-radius: 9px;
    background: linear-gradient(120deg, #6366f1, #7c3aed);
    color: white;
    font-size: 14px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.2s;
}

.apply-btn:hover {
    background: #4f46e5;
    transform: translateY(-2px);
}



.no-jobs {
    background: #151e31;
    border: 1px solid #293650;
    border-radius: 15px;
    padding: 45px 20px;
    text-align: center;
}

.no-jobs h3 {
    color: #ffffff;
    margin-bottom: 10px;
}

.no-jobs p {
    color: #94a3b8;
}



.success-message,
.error-message {
    max-width: 600px;
    margin: 20px auto;
    padding: 15px;
    border-radius: 9px;
    text-align: center;
    font-weight: 600;
}

.success-message {
    background: #14532d;
    color: #bbf7d0;
}

.error-message {
    background: #7f1d1d;
    color: #fecaca;
}



@media(max-width: 900px) {
    .search-form {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .jobs-grid {
        grid-template-columns: 1fr;
    }
}

@media(max-width: 600px) {
    .dash-container {
        width: 92%;
    }

    .hero-section {
        padding: 25px;
        display: block;
    }

    .hero-section h1 {
        font-size: 27px;
    }

    .search-section {
        padding: 20px;
    }

    .search-form {
        grid-template-columns: 1fr;
    }

    .jobs-heading h2 {
        font-size: 23px;
    }
}

.back-link {
    display: inline-block;
    color: #a78bfa;
    text-decoration: none;
    font-size: 14px;
    margin-bottom: 25px;
}

.back-link:hover {
    color: #c4b5fd;
}

</style>
</head>

<body class="dashboard-page">




<main class="dash-container">

<a href="${pageContext.request.contextPath}/dashboard.jsp"
   class="back-link">
    ← Back to Dashboard
</a>

    <section class="hero-section">

        <div>
            <h1>Find Your Next Opportunity</h1>
            <p>Explore opportunities that match your skills and career goals.</p>
        </div>

    </section>


  

    <section class="search-section">

        <h2>Find Your Dream Job</h2>

        <p>Discover the right opportunity for your career.</p>

        <form class="search-form"
              action="${pageContext.request.contextPath}/jobs"
              method="get">

            <input type="text"
                   name="keyword"
                   placeholder="Job title or company"
                   value="<%= keyword %>">

            <input type="text"
                   name="location"
                   placeholder="Enter location"
                   value="<%= location %>">

            <select name="jobType">

                <option value="">All Job Types</option>

                <option value="Full-time"
                    <%= "Full-time".equals(jobType) ? "selected" : "" %>>
                    Full-time
                </option>

                <option value="Part-time"
                    <%= "Part-time".equals(jobType) ? "selected" : "" %>>
                    Part-time
                </option>

                <option value="Internship"
                    <%= "Internship".equals(jobType) ? "selected" : "" %>>
                    Internship
                </option>

            </select>

            <select name="experience">

                <option value="">All Experience</option>

                <option value="Fresher"
                    <%= "Fresher".equals(experience) ? "selected" : "" %>>
                    Fresher
                </option>

                <option value="Experienced"
                    <%= "Experienced".equals(experience) ? "selected" : "" %>>
                    Experienced
                </option>

            </select>

            <button type="submit" class="search-btn">
                Search Jobs
            </button>

            <a href="${pageContext.request.contextPath}/jobs"
               class="clear-btn">
                Clear Filters
            </a>

        </form>

    </section>


   

    <section class="jobs-section">

        <div class="jobs-heading">

            <h2>Available Jobs</h2>

            <% if (jobs != null && !jobs.isEmpty()) { %>
                <span class="job-count">
                    <%= jobs.size() %> opportunities found
                </span>
            <% } %>

        </div>


        <% if (jobs == null || jobs.isEmpty()) { %>

            <div class="no-jobs">

                <h3>No matching jobs found</h3>

                <p>Try changing your search keyword or filters.</p>

            </div>

        <% } else { %>

            <div class="jobs-grid">

                <% for (Job job : jobs) { %>

                    <div class="job-card">

                        <h3><%= job.getTitle() %></h3>

                        <p class="job-company">
                            <%= job.getCompany() %>
                        </p>

                        <div class="job-meta">

                            <span><%= job.getLocation() %></span>

                            <span><%= job.getJobType() %></span>

                            <span><%= job.getExperience() %></span>

                        </div>

                        <p class="job-salary">
                            <%= job.getSalary() %>
                        </p>

                        <p class="job-description">
                            <%= job.getDescription() %>
                        </p>

                        <p class="job-requirements">
                            <strong>Required Skills:</strong>
                            <%= job.getRequirements() %>
                        </p>

                        <form action="${pageContext.request.contextPath}/applyJob"
                              method="post">

                            <input type="hidden"
                                   name="jobId"
                                   value="<%= job.getId() %>">

                            <button type="submit" class="apply-btn">
                                Apply Now
                            </button>

                        </form>

                    </div>

                <% } %>

            </div>

        <% } %>

    </section>

</main>


<%
    String status = request.getParameter("status");

    if ("applied".equals(status)) {
%>

    <div class="success-message">
        Job applied successfully!
    </div>

<%
    } else if ("error".equals(status)) {
%>

    <div class="error-message">
        Unable to apply. You may have already applied.
    </div>

<%
    }
%>

</body>
</html>
