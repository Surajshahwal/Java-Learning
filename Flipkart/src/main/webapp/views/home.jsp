
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Flipkart - Online Shopping</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f1f3f6;
            color: #212121;
        }

        /* Navigation Bar */
        .navbar {
            background: #2874f0;
            padding: 13px 6%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            flex-wrap: wrap;
            color: white;
        }

        .logo {
            font-size: 27px;
            font-weight: bold;
            font-style: italic;
            color: white;
        }

        .logo span {
            color: #ffe500;
        }

        .search-box {
            flex: 1;
            max-width: 500px;
            display: flex;
        }

        .search-box input {
            width: 100%;
            padding: 12px;
            border: none;
            outline: none;
            border-radius: 4px 0 0 4px;
            font-size: 14px;
        }

        .search-box button {
            padding: 12px 18px;
            border: none;
            background: #ffe500;
            color: #2874f0;
            font-weight: bold;
            cursor: pointer;
            border-radius: 0 4px 4px 0;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
        }

        .nav-links a:hover {
            color: #ffe500;
        }

        /* Welcome Banner */
        .welcome {
            background: white;
            margin: 20px auto;
            padding: 25px;
            width: 90%;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }

        .welcome h2 {
            color: #2874f0;
            margin-bottom: 10px;
        }

        .welcome p {
            color: #666;
            font-size: 14px;
        }

        /* Categories */
        .section {
            width: 90%;
            margin: 20px auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
        }

        .section-title {
            font-size: 22px;
            margin-bottom: 22px;
            color: #212121;
        }

        .categories {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(110px, 1fr));
            gap: 20px;
            text-align: center;
        }

        .category {
            padding: 15px 8px;
            border-radius: 8px;
            transition: 0.3s;
        }

        .category:hover {
            background: #f1f5ff;
            transform: translateY(-4px);
        }

        .category .emoji {
            font-size: 38px;
            margin-bottom: 12px;
        }

        .category p {
            font-size: 14px;
            font-weight: bold;
        }

        /* Products */
        .products {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 20px;
        }

        .product {
            border: 1px solid #eee;
            border-radius: 8px;
            padding: 20px;
            text-align: center;
            transition: 0.3s;
        }

        .product:hover {
            box-shadow: 0 5px 15px rgba(0,0,0,0.10);
            transform: translateY(-4px);
        }

        .product-image {
            height: 120px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 65px;
            margin-bottom: 15px;
        }

        .product h3 {
            font-size: 16px;
            margin-bottom: 10px;
        }

        .product p {
            color: #388e3c;
            font-weight: bold;
            margin-bottom: 12px;
        }

        .product button {
            background: #fb641b;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            font-weight: bold;
            cursor: pointer;
        }

        .product button:hover {
            background: #e85b16;
        }

        /* Footer */
        footer {
            background: #172337;
            color: white;
            padding: 25px;
            text-align: center;
            margin-top: 30px;
            font-size: 14px;
        }

        @media (max-width: 650px) {
            .navbar {
                justify-content: center;
            }

            .search-box {
                order: 3;
                flex-basis: 100%;
            }

            .nav-links {
                gap: 12px;
            }

            .welcome, .section {
                width: 94%;
                padding: 18px;
            }
        }
    </style>
</head>

<body>

    <!-- Navigation Bar -->
    <header class="navbar">

        <div class="logo">
            Flipkart<span>.</span>
        </div>

        <div class="search-box">
            <input type="text" placeholder="Search for products, brands and more">
            <button type="button">Search</button>
        </div>

        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/login">
                Logout
            </a>
            <a href="#">Cart 🛒</a>
        </div>

    </header>

    <!-- Welcome Section -->
    <section class="welcome">

        <h2>Welcome to Flipkart!</h2>

        <h3>Hello, ${user.fullName} 👋</h3>

        <br>

        <p>
            You have successfully logged in.
            Explore amazing products and enjoy shopping!
        </p>

    </section>

    <!-- Categories Section -->
    <section class="section">

        <h2 class="section-title">Shop By Categories</h2>

        <div class="categories">

            <div class="category">
                <div class="emoji">📱</div>
                <p>Mobiles</p>
            </div>

            <div class="category">
                <div class="emoji">💻</div>
                <p>Electronics</p>
            </div>

            <div class="category">
                <div class="emoji">👕</div>
                <p>Fashion</p>
            </div>

            <div class="category">
                <div class="emoji">🏠</div>
                <p>Home</p>
            </div>

            <div class="category">
                <div class="emoji">📺</div>
                <p>Appliances</p>
            </div>

            <div class="category">
                <div class="emoji">⌚</div>
                <p>Accessories</p>
            </div>

        </div>

    </section>

    <!-- Products Section -->
    <section class="section">

        <h2 class="section-title">Best Deals For You</h2>

        <div class="products">

            <div class="product">
                <div class="product-image">📱</div>
                <h3>Smartphone</h3>
                <p>Starting from ₹9,999</p>
                <button type="button">View Details</button>
            </div>

            <div class="product">
                <div class="product-image">💻</div>
                <h3>Laptop</h3>
                <p>Starting from ₹29,999</p>
                <button type="button">View Details</button>
            </div>

            <div class="product">
                <div class="product-image">🎧</div>
                <h3>Headphones</h3>
                <p>Starting from ₹999</p>
                <button type="button">View Details</button>
            </div>

            <div class="product">
                <div class="product-image">⌚</div>
                <h3>Smart Watch</h3>
                <p>Starting from ₹1,499</p>
                <button type="button">View Details</button>
            </div>

        </div>

    </section>

    <!-- Footer -->
    <footer>
        <p>© 2026 Flipkart Shopping Project | All Rights Reserved</p>
        <p style="margin-top: 10px;">Made with ❤️ for Online Shopping</p>
    </footer>

</body>
</html>
