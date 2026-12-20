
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

<title>Edit Profile | CareerPilot AI</title>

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



.profile-page {
    max-width: 750px;
    margin: 0 auto;
}



.back-link {
    display: inline-block;
    color: #a78bfa;
    text-decoration: none;
    font-size: 14px;
    margin-bottom: 28px;
}

.back-link:hover {
    color: #c4b5fd;
}



.page-heading {
    margin-bottom: 28px;
}

.page-heading h1 {
    font-size: 30px;
    margin-bottom: 10px;
    color: #ffffff;
}

.page-heading p {
    color: #94a3b8;
    font-size: 14px;
}



.form-card {
    background: #151e31 !important;
    border: 1px solid #26334d !important;
    border-radius: 16px;
    padding: 32px;
    box-shadow: none !important;
}

.form-card h2 {
    color: #ffffff !important;
    font-size: 21px;
    margin-bottom: 25px;
}



.form-card label {
    display: block;
    color: #cbd5e1 !important;
    font-size: 14px;
    margin: 20px 0 9px;
}

.form-card input,
.form-card textarea {
    width: 100%;
    padding: 14px;
    background: #0d1528 !important;
    color: #ffffff !important;
    border: 1px solid #34435f !important;
    border-radius: 9px;
    font-size: 14px;
    outline: none;
}

.form-card input:focus,
.form-card textarea:focus {
    border-color: #8b5cf6 !important;
    box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.12);
}

.form-card textarea {
    resize: vertical;
    min-height: 110px;
}



.premium-btn {
    width: 100%;
    margin-top: 25px;
    padding: 14px;
    background: linear-gradient(135deg, #7c3aed, #4f46e5) !important;
    color: white !important;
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
        padding: 22px;
    }

    .page-heading h1 {
        font-size: 25px;
    }
}

</style>

</head>

<body>

<div class="profile-page">

   

    <a href="${pageContext.request.contextPath}/dashboard.jsp"
       class="back-link">
        ← Back to Dashboard
    </a>


    

    <div class="page-heading">

        <h1>Edit Your Profile</h1>

        <p>Keep your professional information updated.</p>

    </div>


   

    <div class="form-card">

        <h2>Personal Information</h2>

        <form action="${pageContext.request.contextPath}/updateProfile"
              method="post">

            <label>Full Name</label>

            <input type="text"
                   name="name"
                   value="<%= user.getName() %>"
                   required>


            <label>Email Address</label>

            <input type="email"
                   name="email"
                   value="<%= user.getEmail() %>"
                   required>


            <label>Qualification</label>

            <input type="text"
                   name="qualification"
                   value="<%= user.getQualification() %>"
                   required>


            <label>Technical Skills</label>

            <textarea name="skills"
                      rows="4"
                      required><%= user.getSkills() %></textarea>


            <button type="submit" class="premium-btn">
                Save Changes
            </button>

        </form>

    </div>

</div>

</body>
</html>
