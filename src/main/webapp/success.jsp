<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Successful</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #10172a, #172554, #312e81);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
}

.card {
    background: white;
    width: 100%;
    max-width: 440px;
    padding: 45px 35px;
    border-radius: 22px;
    text-align: center;
    box-shadow: 0 20px 60px rgba(0,0,0,0.3);
}

.check {
    width: 85px;
    height: 85px;
    background: #dcfce7;
    color: #16a34a;
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 45px;
    margin: 0 auto 25px;
}

h1 {
    color: #172554;
    font-size: 27px;
    margin-bottom: 13px;
}

p {
    color: #64748b;
    line-height: 1.6;
    font-size: 15px;
}

.brand {
    color: #4f46e5;
    font-weight: bold;
}

.btn {
    display: inline-block;
    margin-top: 28px;
    padding: 14px 30px;
    background: #4f46e5;
    color: white;
    text-decoration: none;
    border-radius: 9px;
    font-weight: bold;
    transition: 0.3s;
}

.btn:hover {
    background: #3730a3;
    transform: translateY(-2px);
}

.footer {
    margin-top: 28px;
    font-size: 12px;
    color: #94a3b8;
}
</style>
</head>

<body>

<div class="card">

    <div class="check">✓</div>

    <h1>Registration Successful!</h1>

    <p>
        Welcome to <span class="brand">CareerPilotAI</span>.
        Your account has been created successfully.
    </p>

    <p style="margin-top: 12px;">
        Start your career journey with us!
    </p>

    <a href="register.jsp" class="btn">
        Back to Registration
    </a>

    <div class="footer">
        © 2026 CareerPilotAI. All rights reserved.
    </div>

</div>

</body>
</html>
    