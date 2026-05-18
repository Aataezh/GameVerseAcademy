<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Login</title>

    <style>
        body{
            font-family: Arial, sans-serif;
            background:#0f7c8f;
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            margin:0;
        }

        .login-container{
            background:#f2f2f2;
            width:420px;
            padding:40px;
            border-radius:8px;
            box-shadow:0 8px 20px rgba(0,0,0,0.2);
        }

        h2{
            text-align:center;
            color:#444;
            margin-bottom:30px;
        }

        label{
            display:block;
            margin-bottom:6px;
            color:#444;
            font-size:14px;
        }

        input[type="text"],
        input[type="password"]{
            width:100%;
            padding:12px;
            margin-bottom:18px;
            border:1px solid #ddd;
            border-radius:3px;
            font-size:14px;
        }

        .checkbox{
            margin-bottom:20px;
            font-size:13px;
            color:#555;
        }

        button{
            width:100%;
            padding:12px;
            background:#0f7c8f;
            color:white;
            border:none;
            font-size:14px;
            font-weight:bold;
            cursor:pointer;
        }

        button:hover{
            background:#0c6573;
        }

        .links{
            text-align:center;
            margin-top:20px;
            font-size:13px;
        }

        .links a{
            color:#0f7c8f;
            text-decoration:none;
        }

        .links a:hover{
            text-decoration:underline;
        }
    </style>

</head>

<body>

<div class="login-container">

    <h2>GameVerse Academy Login</h2>

    <form action="<%= request.getContextPath() %>/LoginController" method="post">

        <label>Email:</label>
        <input type="text" name="login" placeholder="Enter email" required>

        <label>Password:</label>
        <input type="password" name="password" placeholder="Enter password" required>

        <div class="checkbox">
            <input type="checkbox"> Show Password
        </div>

        <button type="submit">SIGN IN</button>

        <div class="links">
            <p><a href="#">Forgot Username / Password?</a></p>
            <p>Don't have an account? <a href="#">Sign up</a></p>
        </div>

    </form>
</div>

</body>
</html>