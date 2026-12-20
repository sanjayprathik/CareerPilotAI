
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="model.User" %>

<%
    User user = (User) session.getAttribute("loggedInUser");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage Resume | CareerPilot AI</title>

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/style.css">

<style>

body {
    background: #0b1120 !important;
    color: #f1f5f9;
    font-family: 'Segoe UI', Arial, sans-serif;
    min-height: 100vh;
    padding: 35px 20px;
}



.resume-page {
    max-width: 750px;
    margin: 0 auto;
}



.back-link {
    display: inline-block;
    color: #a78bfa !important;
    text-decoration: none;
    font-size: 14px;
    margin-bottom: 28px;
}

.back-link:hover {
    color: #c4b5fd !important;
}



.page-heading {
    margin-bottom: 28px;
}

.page-heading h1 {
    font-size: 30px;
    color: #ffffff;
    margin-bottom: 10px;
}

.page-heading p {
    color: #94a3b8;
    font-size: 14px;
}



.form-card {
    background: #151e31 !important;
    border: 1px solid #26334d !important;
    border-radius: 16px;
    padding: 35px;
    text-align: center;
    box-shadow: none !important;
}

.resume-icon {
    font-size: 52px;
    margin-bottom: 18px;
}

.form-card h2 {
    color: #ffffff !important;
    font-size: 22px;
    margin-bottom: 12px;
}

.form-description {
    color: #94a3b8 !important;
    font-size: 14px;
    margin-bottom: 25px;
    line-height: 1.6;
}



.success-message {
    color: #86efac !important;
    background: rgba(34, 197, 94, 0.12) !important;
    border: 1px solid rgba(34, 197, 94, 0.25);
    padding: 13px;
    border-radius: 9px;
    margin-bottom: 18px;
}

.error-message {
    color: #fca5a5 !important;
    background: rgba(239, 68, 68, 0.12) !important;
    border: 1px solid rgba(239, 68, 68, 0.25);
    padding: 13px;
    border-radius: 9px;
    margin-bottom: 18px;
}

/* Current Resume */

.current-resume {
    background: #0d1528 !important;
    border: 1px solid #34435f !important;
    border-radius: 10px;
    padding: 17px;
    margin-bottom: 25px;
    color: #ffffff !important;
    text-align: left;
}

.current-resume strong {
    display: block;
    color: #a78bfa;
    font-size: 13px;
    margin-bottom: 9px;
}

.current-resume p {
    color: #cbd5e1;
    font-size: 14px;
    overflow-wrap: anywhere;
}



.form-card label {
    display: block;
    color: #cbd5e1 !important;
    font-size: 14px;
    text-align: left;
    margin-bottom: 10px;
}

.form-card input[type="file"] {
    width: 100%;
    padding: 15px;
    background: #0d1528 !important;
    color: #cbd5e1 !important;
    border: 1px solid #34435f !important;
    border-radius: 9px;
    margin-bottom: 20px;
    font-size: 13px;
}

/* Upload Button */

.premium-btn {
    width: 100%;
    padding: 14px;
    background: linear-gradient(135deg, #7c3aed, #4f46e5) !important;
    color: #ffffff !important;
    border: none;
    border-radius: 9px;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.2s;
}

.premium-btn:hover {
    opacity: 0.88;
}

@media(max-width: 600px) {

    .form-card {
        padding: 23px;
    }

    .page-heading h1 {
        font-size: 25px;
    }

}

</style>

</head>

<body>

<div class="resume-page">

   

    <a href="${pageContext.request.contextPath}/dashboard.jsp"
       class="back-link">

        ← Back to Dashboard

    </a>


    

    <div class="page-heading">

        <h1>Manage Your Resume</h1>

        <p>
            Upload your latest resume and prepare for your next opportunity.
        </p>

    </div>


    

    <div class="form-card">

        <div class="resume-icon">📄</div>

        <h2>Upload Your Resume</h2>

        <p class="form-description">
            Upload your professional resume in PDF format.
        </p>


        

        <% if(request.getAttribute("message") != null) { %>

            <div class="success-message">
                <%= request.getAttribute("message") %>
            </div>

        <% } %>


      

        <% if(request.getAttribute("error") != null) { %>

            <div class="error-message">
                <%= request.getAttribute("error") %>
            </div>

        <% } %>


       

        <% if(user.getResume() != null &&
              !user.getResume().isEmpty()) { %>

            <div class="current-resume">

                <strong>✓ Current Resume</strong>

                <p><%= user.getResume() %></p>

            </div>

        <% } %>


       

        <form action="${pageContext.request.contextPath}/uploadResume"
              method="post"
              enctype="multipart/form-data">

            <label>Select Resume (PDF)</label>

            <input type="file"
                   name="resume"
                   accept=".pdf,application/pdf"
                   required>

            <button type="submit" class="premium-btn">
                Upload Resume
            </button>

        </form>

    </div>

</div>

</body>
</html>
