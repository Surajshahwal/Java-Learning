
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Flipkart - Verify OTP</title>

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
            margin-bottom: 25px;
        }

        .success {
            color: #188038;
            font-size: 14px;
            margin-bottom: 12px;
        }

        .error {
            color: #d93025;
            font-size: 14px;
            margin-bottom: 15px;
        }

        .form-group {
            margin-top: 25px;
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
            padding: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 20px;
            letter-spacing: 8px;
            text-align: center;
            outline: none;
            transition: 0.3s;
        }

        .form-group input:focus {
            border-color: #2874f0;
            box-shadow: 0 0 5px rgba(40,116,240,0.2);
        }

        .verify-btn {
            width: 100%;
            padding: 14px;
            margin-top: 25px;
            background: #fb641b;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .verify-btn:hover {
            background: #e85b16;
        }

        .footer {
            margin-top: 25px;
            text-align: center;
            font-size: 13px;
            color: #777;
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

            <p>Email Verification</p>
            <br>

            <p>One more step to recover your account!</p>
            <br>

            <p>Enter the six-digit OTP sent to your registered email address.</p>
        </div>

        <div class="right-panel">

            <h2>Verify Your Email</h2>

            <p class="subtitle">
                Please check your email inbox and enter the OTP below.
            </p>

            <p class="success">${msg}</p>
            <p class="error">${error}</p>

            <form action="<%= request.getContextPath() %>/verifyotp"
                  method="post">

                <input type="hidden" name="email" value="${email}">

                <div class="form-group">
                    <label>Enter 6-Digit OTP</label>

                    <input type="text" name="otp"
                           maxlength="6"
                           pattern="[0-9]{6}"
                           inputmode="numeric"
                           placeholder="000000"
                           autocomplete="one-time-code"
                           required>
                </div>

                <button type="submit" class="verify-btn">
                    VERIFY OTP
                </button>

            </form>

            <div class="footer">
                Your OTP is valid for 5 minutes.
            </div>

        </div>

    </div>

</body>
</html>
