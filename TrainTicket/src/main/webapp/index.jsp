
<!DOCTYPE html>
<html>
<head>
    <title>Instagram - Sign Up</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #fafafa;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .signup-container {
            width: 350px;
            background: white;
            border: 1px solid #dbdbdb;
            padding: 35px 40px;
            text-align: center;
        }

        .logo {
            font-family: cursive;
            font-size: 42px;
            font-weight: bold;
            margin-bottom: 15px;
            color: #262626;
        }

        .heading {
            color: #737373;
            font-size: 15px;
            font-weight: bold;
            margin-bottom: 25px;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 10px;
            border: 1px solid #dbdbdb;
            border-radius: 4px;
            background: #fafafa;
            font-size: 12px;
            outline: none;
        }

        input:focus {
            border-color: #a8a8a8;
        }

        input[type="submit"] {
            background: #0095f6;
            color: white;
            font-size: 14px;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            margin-top: 10px;
        }

        input[type="submit"]:hover {
            background: #1877f2;
        }

        .login {
            margin-top: 20px;
            padding: 20px 0;
            border: 1px solid #dbdbdb;
            background: white;
            font-size: 14px;
        }

        .login a {
            color: #0095f6;
            text-decoration: none;
            font-weight: bold;
        }

        .footer {
            margin-top: 25px;
            color: #737373;
            font-size: 12px;
        }
    </style>
</head>

<body>

    <div class="signup-container">

        <div class="logo">Instagram</div>

        <p class="heading">
            Sign up to see photos and videos from your friends.
        </p>

        <form action="signup" method="post">

            <input type="text"
                   name="firstName"
                   placeholder="First Name"
                   required>

            <input type="text"
                   name="lastName"
                   placeholder="Last Name"
                   required>

            <input type="email"
                   name="email"
                   placeholder="Email Address"
                   required>

            <input type="text"
                   name="userId"
                   placeholder="Username"
                   required>

            <input type="submit"
                   value="Create Account">

        </form>

        <div class="footer">
            By signing up, you agree to our Terms,
            Privacy Policy and Cookies Policy.
        </div>

    </div>

    <div class="login">
        Have an account?
        <a href="login.jsp">Log in</a>
    </div>

</body>
</html>
