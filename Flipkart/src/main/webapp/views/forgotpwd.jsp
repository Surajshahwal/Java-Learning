
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Flipkart - Forgot Password</title>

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
            padding: 60px 45px;
        }

        h2 {
            color: #172337;
            font-size: 28px;
            margin-bottom: 12px;
        }

        .subtitle {
            color: #777;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 30px;
        }

        .error {
            color: #d93025;
            font-size: 14px;
            margin-bottom: 15px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            color: #333;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 10px;
        }

        .form-group input {
            width: 100%;
            padding: 14px;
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

        .submit-btn {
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

        .submit-btn:hover {
            background: #e85b16;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: #2874f0;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
        }

        .back-link:hover {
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
            <p>Forgot your password?</p>
            <br>
            <p>Don't worry! We will help you recover your account.</p>
            <br>
            <p>Enter your registered email address to receive an OTP.</p>
        </div>

        <div class="right-panel">

            <h2>Forgot Password</h2>

            <p class="subtitle">
                Enter your registered email address.
                We will send you a verification OTP.
            </p>

            <p class="error">
                <%= request.getAttribute("error") != null
                    ? request.getAttribute("error") : "" %>
            </p>

            <form action="<%= request.getContextPath() %>/forgetpwd"
                  method="post">

                <div class="form-group">
                    <label>Email Address</label>

                    <input type="email" name="email"
                           placeholder="Enter your registered email"
                           required>
                </div>

                <button type="submit" class="submit-btn">
                    SEND OTP
                </button>

            </form>

            <a class="back-link"
               href="<%= request.getContextPath() %>/login">
                ← Back to Login
            </a>

        </div>

    </div>

</body>
</html>
