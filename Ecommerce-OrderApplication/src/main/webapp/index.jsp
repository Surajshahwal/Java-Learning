
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>ShopEase | Ecommerce Order Application</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f7fb;
            color: #333;
        }

        /* Navbar */

        .navbar {
            background: #172554;
            color: white;
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar h2 {
            font-size: 27px;
        }

        .navbar span {
            color: #38bdf8;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            margin-left: 25px;
            font-size: 15px;
            transition: 0.3s;
        }

        .navbar a:hover {
            color: #38bdf8;
        }

        /* Hero Section */

        .hero {
            min-height: 400px;
            background: linear-gradient(120deg, #1e3a8a, #2563eb);
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 40px 20px;
        }

        .hero h1 {
            font-size: 44px;
            margin-bottom: 18px;
        }

        .hero p {
            font-size: 19px;
            margin-bottom: 35px;
            color: #dbeafe;
        }

        .hero-buttons {
            display: flex;
            gap: 18px;
        }

        .btn {
            padding: 15px 30px;
            border-radius: 9px;
            text-decoration: none;
            font-weight: bold;
            font-size: 16px;
            transition: 0.3s;
        }

        .primary {
            background: #f97316;
            color: white;
        }

        .secondary {
            background: white;
            color: #1e40af;
        }

        .btn:hover {
            transform: translateY(-4px);
            opacity: 0.9;
        }

        /* Features Section */

        .features {
            padding: 65px 8%;
            text-align: center;
        }

        .features h2 {
            font-size: 30px;
            margin-bottom: 40px;
            color: #172554;
        }

        .cards {
            display: flex;
            justify-content: center;
            gap: 30px;
            flex-wrap: wrap;
        }

        .card {
            background: white;
            padding: 35px 25px;
            width: 300px;
            border-radius: 14px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        }

        /* CSS Based Icons */

        .icon {
            width: 75px;
            height: 75px;
            background: #dbeafe;
            color: #1d4ed8;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0 auto 22px;
            font-size: 17px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .card h3 {
            color: #1e40af;
            margin-bottom: 15px;
            font-size: 21px;
        }

        .card p {
            color: #666;
            line-height: 1.7;
            margin-bottom: 25px;
        }

        .card a {
            display: inline-block;
            background: #2563eb;
            color: white;
            padding: 12px 25px;
            text-decoration: none;
            border-radius: 7px;
            transition: 0.3s;
        }

        .card a:hover {
            background: #1d4ed8;
        }

        /* Footer */

        footer {
            background: #172554;
            color: white;
            text-align: center;
            padding: 22px;
        }

        /* Responsive Design */

        @media(max-width: 600px) {

            .navbar {
                flex-direction: column;
                gap: 18px;
            }

            .navbar a {
                margin: 0 7px;
            }

            .hero h1 {
                font-size: 30px;
            }

            .hero p {
                font-size: 16px;
            }

            .hero-buttons {
                flex-direction: column;
                width: 100%;
                max-width: 280px;
            }

            .features {
                padding: 45px 5%;
            }

            .card {
                width: 100%;
            }
        }

    </style>

</head>

<body>

    <!-- Navigation Bar -->

    <div class="navbar">

        <h2>Shop<span>Ease</span></h2>

        <div>
            <a href="index.html">Home</a>
            <a href="placeOrder">Place Order</a>
            <a href="trackOrder">Track Order</a>
        </div>

    </div>


    <!-- Hero Section -->

    <section class="hero">

        <h1>Welcome to ShopEase</h1>

        <p>
            Your One-Stop Destination for Easy Online Ordering
        </p>

        <div class="hero-buttons">

            <a href="placeOrder" class="btn primary">
                Place New Order
            </a>

            <a href="trackOrder" class="btn secondary">
                Track Your Order
            </a>

        </div>

    </section>


    <!-- Features Section -->

    <section class="features">

        <h2>Manage Your Orders Easily</h2>

        <div class="cards">

            <!-- Place Order Card -->

            <div class="card">

                <div class="icon">
                    ORDER
                </div>

                <h3>Place New Order</h3>

                <p>
                    Explore our ordering system and
                    place your order quickly and easily.
                </p>

                <a href="placeOrder">
                    Order Now
                </a>

            </div>


            <!-- Track Order Card -->

            <div class="card">

                <div class="icon">
                    TRACK
                </div>

                <h3>Track Your Order</h3>

                <p>
                    Check your order details and
                    monitor your delivery status.
                </p>

                <a href="trackOrder">
                    Track Now
                </a>

            </div>

        </div>

    </section>


    <!-- Footer -->

    <footer>

        <p>
            Copyright 2026 ShopEase |
            Ecommerce Order Management System
        </p>

    </footer>

</body>
</html>
