
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="model.Job" %>

<%
    if (session.getAttribute("adminLoggedIn") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    Job job = (Job) request.getAttribute("job");

    if (job == null) {
        response.sendRedirect("adminJobs");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Edit Job | CareerPilot AI</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #0b1120;
    color: white;
    padding: 40px 20px;
}

.container {
    max-width: 750px;
    margin: auto;
    background: #151f33;
    border: 1px solid #263550;
    border-radius: 16px;
    padding: 35px;
}

h1 {
    font-size: 27px;
    margin-bottom: 10px;
}

.subtitle {
    color: #94a3b8;
    margin-bottom: 28px;
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
}

.field {
    display: flex;
    flex-direction: column;
    gap: 9px;
}

.full {
    grid-column: span 2;
}

label {
    color: #cbd5e1;
    font-size: 14px;
}

input, select, textarea {
    width: 100%;
    padding: 13px;
    background: #0b1120;
    border: 1px solid #334155;
    border-radius: 8px;
    color: white;
    outline: none;
}

input:focus, select:focus, textarea:focus {
    border-color: #3b82f6;
}

textarea {
    min-height: 110px;
    resize: vertical;
}

.actions {
    display: flex;
    gap: 12px;
    margin-top: 25px;
}

button, .back {
    padding: 13px 22px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    text-decoration: none;
    font-weight: bold;
}

button {
    background: #2563eb;
    color: white;
}

.back {
    background: #263550;
    color: white;
}

@media(max-width: 600px) {
    .form-grid {
        grid-template-columns: 1fr;
    }

    .full {
        grid-column: span 1;
    }

    .container {
        padding: 22px;
    }
}
</style>
</head>

<body>

<div class="container">

    <h1>Edit Job</h1>

    <p class="subtitle">
        Update the job opportunity details.
    </p>

    <form action="${pageContext.request.contextPath}/updateJob"
          method="post">

        <input type="hidden" name="id"
               value="<%= job.getId() %>">

        <div class="form-grid">

            <div class="field">
                <label>Job Title</label>
                <input type="text" name="title"
                       value="<%= job.getTitle() %>" required>
            </div>

            <div class="field">
                <label>Company</label>
                <input type="text" name="company"
                       value="<%= job.getCompany() %>" required>
            </div>

            <div class="field">
                <label>Location</label>
                <input type="text" name="location"
                       value="<%= job.getLocation() %>" required>
            </div>

            <div class="field">
                <label>Job Type</label>
                <select name="jobType" required>
                    <option value="Full Time"
                        <%= "Full Time".equals(job.getJobType()) ? "selected" : "" %>>
                        Full Time
                    </option>

                    <option value="Part Time"
                        <%= "Part Time".equals(job.getJobType()) ? "selected" : "" %>>
                        Part Time
                    </option>

                    <option value="Internship"
                        <%= "Internship".equals(job.getJobType()) ? "selected" : "" %>>
                        Internship
                    </option>

                    <option value="Remote"
                        <%= "Remote".equals(job.getJobType()) ? "selected" : "" %>>
                        Remote
                    </option>
                </select>
            </div>

            <div class="field">
                <label>Experience</label>
                <input type="text" name="experience"
                       value="<%= job.getExperience() %>" required>
            </div>

            <div class="field">
                <label>Salary</label>
                <input type="text" name="salary"
                       value="<%= job.getSalary() %>" required>
            </div>

            <div class="field full">
                <label>Job Description</label>
                <textarea name="description" required><%= job.getDescription() %></textarea>
            </div>

            <div class="field full">
                <label>Requirements</label>
                <textarea name="requirements" required><%= job.getRequirements() %></textarea>
            </div>

        </div>

        <div class="actions">

            <button type="submit">
                Update Job
            </button>

            <a href="${pageContext.request.contextPath}/adminJobs"
               class="back">
                Cancel
            </a>

        </div>

    </form>

</div>

</body>
</html>
