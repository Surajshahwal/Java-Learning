
<!DOCTYPE html>
<html>
<head>
    <title>Flipkart - Create Account</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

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
            padding: 30px 15px;
        }

        .container {
            width: 100%;
            max-width: 950px;
            display: flex;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 25px rgba(0,0,0,0.12);
        }

        .left-panel {
            width: 38%;
            background: #2874f0;
            color: white;
            padding: 55px 35px;
        }

        .left-panel h1 {
            font-size: 30px;
            margin-bottom: 20px;
        }

        .left-panel p {
            font-size: 17px;
            line-height: 1.7;
            color: #e5efff;
        }

        .right-panel {
            width: 62%;
            padding: 40px;
        }

        .right-panel h2 {
            color: #172337;
            font-size: 27px;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #777;
            margin-bottom: 25px;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 17px;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            font-weight: bold;
            color: #333;
            margin-bottom: 8px;
        }

        .form-group input:not([type="radio"]),
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            transition: 0.3s;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            border-color: #2874f0;
            box-shadow: 0 0 5px rgba(40,116,240,0.2);
        }

        .form-group textarea {
            height: 75px;
            resize: vertical;
        }

        .gender-options {
            display: flex;
            gap: 25px;
            align-items: center;
        }

        .gender-options label {
            font-weight: normal;
            margin: 0;
        }

        .gender-options input {
            accent-color: #2874f0;
            margin-right: 5px;
        }

        .register-btn {
            width: 100%;
            padding: 14px;
            background: #fb641b;
            border: none;
            border-radius: 6px;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 8px;
            transition: 0.3s;
        }

        .register-btn:hover {
            background: #e85b16;
        }

        .footer {
            text-align: center;
            margin-top: 20px;
            font-size: 13px;
            color: #777;
        }

        @media (max-width: 700px) {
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
                padding: 30px 22px;
            }
        }
    </style>
</head>

<body>

    <div class="container">

        <div class="left-panel">
            <h1>Flipkart</h1>
            <p>Looks like you're new here!</p>
            <br>
            <p>Sign up with your details and get started with your shopping journey.</p>
        </div>

        <div class="right-panel">

            <h2>Create Account</h2>
            <p class="subtitle">Register to enjoy shopping with Flipkart.</p>

            <form action="register" method="post">

                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName"
                           placeholder="Enter your full name" required>
                </div>

                <div class="form-group">
                    <label>Mobile Number</label>
                    <input type="tel" name="phno"
                           placeholder="Enter your mobile number" required>
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email"
                           placeholder="Enter your email address" required>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="pwd"
                           placeholder="Create password" required>
                </div>

                <div class="form-group">
                    <label>Confirm Password</label>
                    <input type="password" name="confirmPwd"
                           placeholder="Confirm your password" required>
                </div>

                <div class="form-group">
                    <label>Gender</label>
                    <div class="gender-options">
                        <label>
                            <input type="radio" name="gender" value="Male">
                            Male
                        </label>

                        <label>
                            <input type="radio" name="gender" value="Female">
                            Female
                        </label>
                    </div>
                </div>

                <div class="form-group">
                    <label>Address</label>
                    <textarea name="address"
                              placeholder="Enter your full address"
                              required></textarea>
                </div>

                <button type="submit" class="register-btn">
                    REGISTER
                </button>

            </form>

            <div class="footer">
                By registering, you agree to our Terms & Privacy Policy.
            </div>

        </div>
    </div>

</body>
</html>
