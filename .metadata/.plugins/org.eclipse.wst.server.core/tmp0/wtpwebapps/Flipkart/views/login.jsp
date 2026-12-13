
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Flipkart - Login</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: #f1f3f6;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            width: 100%;
            max-width: 850px;
            display: flex;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 25px rgba(0,0,0,0.12);
        }

        .left-panel {
            width: 40%;
            background: #2874f0;
            color: white;
            padding: 55px 35px;
        }

        .left-panel h1 {
            font-size: 32px;
            margin-bottom: 25px;
        }

        .left-panel p {
            font-size: 17px;
            line-height: 1.7;
            color: #e5efff;
        }

        .right-panel {
            width: 60%;
            padding: 55px 45px;
        }

        h2 {
            color: #172337;
            font-size: 28px;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #777;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .message {
            font-size: 14px;
            margin-bottom: 15px;
        }

        .error {
            color: #d93025;
        }

        .success {
            color: #188038;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            color: #333;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 9px;
        }

        .form-group input {
            width: 100%;
            padding: 13px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            transition: 0.3s;
        }

        .form-group input:focus {
            border-color: #2874f0;
            box-shadow: 0 0 5px rgba(40,116,240,0.2);
        }

        .login-btn {
            width: 100%;
            padding: 14px;
            background: #fb641b;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .login-btn:hover {
            background: #e85b16;
        }

        .links {
            text-align: center;
            margin-top: 25px;
            line-height: 2.5;
        }

        .links a {
            color: #2874f0;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
        }

        .links a:hover {
            text-decoration: underline;
        }

        @media (max-width: 650px) {
            .container {
                flex-direction: column;
            }

            .left-panel,
            .right-panel {
                width: 100%;
            }

            .left-panel {
                padding: 30px;
            }

            .right-panel {
                padding: 35px 25px;
            }
        }
    </style>
</head>

<body>

    <div class="container">

        <div class="left-panel">
            <h1>Flipkart</h1>
            <p>Welcome Back!</p>
            <br>
            <p>Login to your account and continue your shopping journey.</p>
            <br>
            <p>Discover great deals and amazing products.</p>
        </div>

        <div class="right-panel">

            <h2>Login</h2>
            <p class="subtitle">Enter your account details to continue.</p>

            <p class="message error">${error}</p>
            <p class="message success">${msg}</p>

            <form action="${pageContext.request.contextPath}/login"
                  method="post">

                <div class="form-group">
                    <label>Email / Mobile Number</label>
                    <input type="text" name="emailOrPhone"
                           placeholder="Enter email or mobile number"
                           required>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="pwd"
                           placeholder="Enter your password"
                           required>
                </div>

                <button type="submit" class="login-btn">
                    LOGIN
                </button>

            </form>

            <div class="links">

                <a href="${pageContext.request.contextPath}/forgetpwd">
                    Forgot Password?
                </a>

                <br>

                <a href="${pageContext.request.contextPath}/">
                    Create New Account
                </a>

            </div>

        </div>
    </div>

</body>
</html>
