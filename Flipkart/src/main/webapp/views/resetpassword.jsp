
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Flipkart - Reset Password</title>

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
            margin-bottom: 12px;
        }

        .subtitle {
            color: #777;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            color: #333;
            font-size: 14px;
            font-weight: bold;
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

        .update-btn {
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

        .update-btn:hover {
            background: #e85b16;
        }

        .footer {
            margin-top: 25px;
            text-align: center;
            color: #777;
            font-size: 13px;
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

            <p>Create a New Password</p>
            <br>

            <p>You have successfully verified your email!</p>
            <br>

            <p>Set a strong new password to secure your account.</p>
        </div>

        <div class="right-panel">

            <h2>Reset Password</h2>

            <p class="subtitle">
                Enter your new password and confirm it below.
            </p>

            <form action="<%= request.getContextPath() %>/resetpassword"
                  method="post">

                <input type="hidden" name="email" value="${email}">

                <div class="form-group">
                    <label>New Password</label>

                    <input type="password" name="newPwd"
                           placeholder="Enter new password"
                           required>
                </div>

                <div class="form-group">
                    <label>Confirm Password</label>

                    <input type="password" name="confirmPwd"
                           placeholder="Confirm new password"
                           required>
                </div>

                <button type="submit" class="update-btn">
                    UPDATE PASSWORD
                </button>

            </form>

            <div class="footer">
                Keep your password safe and secure.
            </div>

        </div>

    </div>

</body>
</html>
