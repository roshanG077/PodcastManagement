<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Account</title>
    <link rel="icon" sizes="90x90" type="image/png" href="${pageContext.request.contextPath}/images/favicon_1.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/Style.css">
</head>

<body class="auth-page-body">

<div class="auth-container">
    <div class="auth-static-box">
        <div class="auth-static-logo">CastHub</div>
        <h2 class="auth-static-title">Sign up to get started</h2>

        <form class="auth-static-form" action="${pageContext.request.contextPath}/register.fin" method="post">
            <input type="text" name="name" 
                   placeholder="Enter your name"
                   required pattern="^[A-Za-z ]{2,80}$"
                   title="please enter the valid name">
            <input type="email" name="email"
                   placeholder="youremails@234gmail.com"
                   required 
                   title="please enter the valid email">
            <input type="password" name="password" 
                   placeholder="Rupal#@457sh"
                   required pattern="^[A-Za-z0-9@#$%&*()_+]{6,30}$"
                   title="password must be 6 to 30 character long">

            <input type="submit" class="auth-static-btn" value="Sign Up">
        </form>

        <a class="auth-static-link" href="${pageContext.request.contextPath}/login.fin">
            Already have an account? Log in
        </a>
    </div>
</div>

</body>
</html>