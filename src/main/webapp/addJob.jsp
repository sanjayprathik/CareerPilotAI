
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("adminLoggedIn") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Job | CareerPilot AI</title>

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
    text-decoration: none;
    cursor: pointer;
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

    <h1>Add New Job</h1>
    <p class="subtitle">Create a new opportunity for candidates.</p>

    <form action="${pageContext.request.contextPath}/addJob"
          method="post">

        <div class="form-grid">

            <div class="field">
                <label>Job Title</label>
                <input type="text" name="title" required>
            </div>

            <div class="field">
                <label>Company</label>
                <input type="text" name="company" required>
            </div>

            <div class="field">
                <label>Location</label>
                <input type="text" name="location" required>
            </div>

            <div class="field">
                <label>Job Type</label>
                <select name="jobType" required>
                    <option value="">Select Job Type</option>
                    <option>Full Time</option>
                    <option>Part Time</option>
                    <option>Internship</option>
                    <option>Remote</option>
                </select>
            </div>

            <div class="field">
                <label>Experience</label>
                <input type="text" name="experience"
                       placeholder="Fresher / 1-2 Years" required>
            </div>

            <div class="field">
                <label>Salary</label>
                <input type="text" name="salary"
                       placeholder="₹15,000 - ₹25,000" required>
            </div>

            <div class="field full">
                <label>Job Description</label>
                <textarea name="description" required></textarea>
            </div>

            <div class="field full">
                <label>Requirements</label>
                <textarea name="requirements" required></textarea>
            </div>

        </div>

        <div class="actions">
            <button type="submit">Publish Job</button>

            <a href="${pageContext.request.contextPath}/adminJobs"
               class="back">Cancel</a>
        </div>

    </form>

</div>

</body>
</html>
