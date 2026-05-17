<%-- 
    Document   : login
    Created on : Apr 22, 2026, 12:00:24 PM
    Author     : abhi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - CastHub</title>
    <link rel="icon" sizes="90x90" type="image/png" href="${pageContext.request.contextPath}/images/favicon_1.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/Style.css">
</head>

<body class="auth-page-body">

<div class="auth-container">
    <div class="auth-static-box">
        <div class="auth-static-logo">CastHub</div>
        <h2 class="auth-static-title">Login to your Account</h2>

        <form class="auth-static-form" action="${pageContext.request.contextPath}/home.fin" method="post">
            <input type="email" name="email"
                   placeholder="youremails@234gmail.com"
                   required 
                   title="please enter the valid email">
            <input type="password" name="password" 
                   placeholder="Rupal#@457sh"
                   required pattern="^[A-Za-z0-9@#$%&*()_+]{6,30}$"
                   title="password must be 6 to 30 character long">

            <input type="submit" class="auth-static-btn" value="Login">
        </form>

        <a class="auth-static-link" href="${pageContext.request.contextPath}/index.fin">
            Don't have an account? Sign up 
        </a>
    </div>
</div>

</body>
</html>

