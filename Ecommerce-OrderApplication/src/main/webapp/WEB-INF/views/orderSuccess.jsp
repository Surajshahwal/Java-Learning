
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Successful | ShopEase</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f1f5f9;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Navbar */
        .navbar {
            background: #172554;
            color: white;
            padding: 20px 8%;
            font-size: 24px;
            font-weight: bold;
        }

        .navbar span {
            color: #38bdf8;
        }

        /* Main Container */
        .container {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }

        .success-card {
            background: white;
            width: 100%;
            max-width: 550px;
            padding: 45px 35px;
            text-align: center;
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        }

        /* Success Icon */
        .success-icon {
            width: 85px;
            height: 85px;
            background: #dcfce7;
            color: #16a34a;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 48px;
            margin: 0 auto 25px;
        }

        h2 {
            color: #15803d;
            font-size: 30px;
            margin-bottom: 12px;
        }

        .message {
            color: #64748b;
            font-size: 16px;
            margin-bottom: 30px;
        }

        /* Order Details */
        .order-details {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            padding: 22px;
            border-radius: 10px;
            margin-bottom: 30px;
        }

        .order-details p {
            color: #475569;
            margin: 12px 0;
            font-size: 16px;
        }

        .order-id {
            color: #1d4ed8;
            font-weight: bold;
            font-size: 20px;
        }

        .status {
            display: inline-block;
            background: #dcfce7;
            color: #15803d;
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: bold;
        }

        /* Buttons */
        .buttons {
            display: flex;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 13px 22px;
            text-decoration: none;
            border-radius: 7px;
            font-weight: bold;
            transition: 0.3s;
        }

        .track {
            background: #2563eb;
            color: white;
        }

        .another {
            background: #f97316;
            color: white;
        }

        .btn:hover {
            opacity: 0.85;
            transform: translateY(-2px);
        }

        /* Footer */
        footer {
            background: #172554;
            color: white;
            text-align: center;
            padding: 18px;
        }

        @media(max-width: 500px) {
            .success-card {
                padding: 30px 20px;
            }

            .buttons {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

    <!-- Navbar -->
    <div class="navbar">
        Shop<span>Ease</span>
    </div>

    <!-- Success Section -->
    <div class="container">

        <div class="success-card">

            <div class="success-icon">
                &#10004;
            </div>

            <h2>Congratulations!</h2>

            <p class="message">
                Your order has been placed successfully.
                Thank you for shopping with us!
            </p>

            <!-- Order Information -->
            <div class="order-details">

                <p>Order ID</p>

                <p class="order-id">
                    ${orderId}
                </p>

                <p>Order Status</p>

                <span class="status">
                    PLACED
                </span>

            </div>

            <!-- Action Buttons -->
            <div class="buttons">

                <a href="${pageContext.request.contextPath}/trackOrder"
                   class="btn track">
                    📦 Track Your Order
                </a>

                <a href="${pageContext.request.contextPath}/placeOrder"
                   class="btn another">
                    🛒 Place Another Order
                </a>

            </div>

        </div>

    </div>

    <!-- Footer -->
    <footer>
        <p>© 2026 ShopEase | Ecommerce Order Management System</p>
    </footer>

</body>
</html>
