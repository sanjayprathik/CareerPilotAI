
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login | CareerPilotAI</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: #0b1120;
    font-family: Arial, sans-serif;
    color: white;
    padding: 20px;
}

.login-container {
    width: 100%;
    max-width: 420px;
    background: #172238;
    padding: 40px;
    border-radius: 18px;
    border: 1px solid #293952;
    box-shadow: 0 15px 40px rgba(0,0,0,0.3);
}

.logo {
    text-align: center;
    font-size: 25px;
    font-weight: bold;
    color: #60a5fa;
    margin-bottom: 12px;
}

.subtitle {
    text-align: center;
    color: #94a3b8;
    margin-bottom: 30px;
    font-size: 14px;
}

h2 {
    text-align: center;
    margin-bottom: 25px;
}

label {
    display: block;
    margin-bottom: 8px;
    color: #cbd5e1;
    font-size: 14px;
}

input {
    width: 100%;
    padding: 13px;
    margin-bottom: 20px;
    background: #0b1120;
    border: 1px solid #334155;
    border-radius: 8px;
    color: white;
    outline: none;
}

input:focus {
    border-color: #3b82f6;
}

button {
    width: 100%;
    padding: 14px;
    background: #2563eb;
    border: none;
    border-radius: 8px;
    color: white;
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #1d4ed8;
}

.error {
    color: #f87171;
    text-align: center;
    margin-bottom: 18px;
    font-size: 14px;
}
</style>
</head>

<body>

<div class="login-container">

    <div class="logo">CareerPilotAI</div>

    <p class="subtitle">Administrator Portal</p>

    <h2>Admin Login</h2>

    <% if ("invalid".equals(request.getParameter("error"))) { %>
        <p class="error">Invalid email or password!</p>
    <% } %>

    <form action="${pageContext.request.contextPath}/adminLogin"
          method="post">

        <label>Email Address</label>
        <input type="email" name="email"
               placeholder="Enter admin email" required>

        <label>Password</label>
        <input type="password" name="password"
               placeholder="Enter password" required>

        <button type="submit">Login to Dashboard</button>

    </form>

</div>

</body>
</html>
