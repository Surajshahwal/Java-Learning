
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Track Your Order | ShopEase</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #f1f5f9;
    color: #334155;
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
    font-size: 25px;
}

.navbar span {
    color: #38bdf8;
}

.navbar a {
    color: white;
    text-decoration: none;
    margin-left: 20px;
}

/* Main Container */
.container {
    max-width: 800px;
    margin: 45px auto;
    padding: 0 20px;
}

/* Search Card */
.search-card {
    background: white;
    padding: 35px;
    border-radius: 12px;
    text-align: center;
    box-shadow: 0 5px 25px rgba(0,0,0,0.07);
}

.search-card h2 {
    color: #172554;
    font-size: 28px;
    margin-bottom: 12px;
}

.search-card p {
    color: #64748b;
    margin-bottom: 25px;
}

.search-form {
    display: flex;
    gap: 12px;
}

.search-form input {
    flex: 1;
    padding: 14px;
    border: 1px solid #cbd5e1;
    border-radius: 7px;
    font-size: 16px;
    outline: none;
}

.search-form input:focus {
    border-color: #2563eb;
}

.search-form button {
    padding: 14px 28px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 16px;
    cursor: pointer;
    font-weight: bold;
}

.search-form button:hover {
    background: #1d4ed8;
}

/* Message */
.message {
    margin-top: 20px;
    color: #dc2626;
    font-weight: bold;
}

/* Order Details */
.order-card {
    background: white;
    padding: 30px;
    margin-top: 30px;
    border-radius: 12px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.07);
}

.order-card h3 {
    color: #172554;
    margin-bottom: 22px;
    font-size: 23px;
}

.details {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
}

.detail-item {
    background: #f8fafc;
    padding: 15px;
    border-radius: 8px;
    border: 1px solid #e2e8f0;
    overflow-wrap: anywhere;
}

.detail-item label {
    display: block;
    color: #64748b;
    font-size: 13px;
    margin-bottom: 8px;
}

.detail-item p {
    color: #172554;
    font-weight: bold;
}

/* Status */
.status {
    display: inline-block;
    background: #dcfce7;
    color: #15803d;
    padding: 8px 18px;
    border-radius: 20px;
    font-weight: bold;
    font-size: 14px;
}

/* Bottom Button */
.bottom {
    text-align: center;
    margin-top: 30px;
}

.bottom a {
    display: inline-block;
    background: #f97316;
    color: white;
    text-decoration: none;
    padding: 13px 25px;
    border-radius: 7px;
    font-weight: bold;
}

.bottom a:hover {
    background: #ea580c;
}

/* Footer */
footer {
    background: #172554;
    color: white;
    text-align: center;
    padding: 20px;
    margin-top: 50px;
}

/* Responsive */
@media(max-width: 600px) {
    .navbar {
        flex-direction: column;
        gap: 15px;
    }

    .search-form {
        flex-direction: column;
    }

    .details {
        grid-template-columns: 1fr;
    }

    .search-card {
        padding: 25px 18px;
    }
}
</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <h2>Shop<span>Ease</span></h2>

    <div>
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/placeOrder">Place Order</a>
    </div>
</div>

<!-- Main Section -->
<div class="container">

    <!-- Search Order -->
    <div class="search-card">

        <h2>📦 Track Your Order</h2>

        <p>
            Enter your Order ID to check your order details
            and current delivery status.
        </p>

        <form action="${pageContext.request.contextPath}/trackOrder"
              method="post"
              class="search-form">

            <input type="number"
                   name="orderId"
                   placeholder="Enter your Order ID"
                   min="1"
                   required>

            <button type="submit">
                Search →
            </button>

        </form>

        <div class="message">
            ${message}
        </div>

    </div>

    <!-- Order Details -->
    <% if (request.getAttribute("order") != null) { %>

    <div class="order-card">

        <h3>Order Details</h3>

        <div class="details">

            <div class="detail-item">
                <label>Order ID</label>
                <p>${order.orderId}</p>
            </div>

            <div class="detail-item">
                <label>Customer Name</label>
                <p>${order.customerName}</p>
            </div>

            <div class="detail-item">
                <label>Mobile Number</label>
                <p>${order.mobileNumber}</p>
            </div>

            <div class="detail-item">
                <label>Product Name</label>
                <p>${order.productName}</p>
            </div>

            <div class="detail-item">
                <label>Product Quantity</label>
                <p>${order.quantity}</p>
            </div>

            <div class="detail-item">
                <label>Order Status</label>
                <p>
                    <span class="status">
                        ${order.orderStatus}
                    </span>
                </p>
            </div>

            <div class="detail-item" style="grid-column: 1 / -1;">
                <label>Delivery Address</label>
                <p>${order.deliveryAddress}</p>
            </div>

        </div>

    </div>

    <% } %>

    <!-- Bottom Button -->
    <div class="bottom">
        <a href="${pageContext.request.contextPath}/placeOrder">
            🛒 Place New Order
        </a>
    </div>

</div>

<!-- Footer -->
<footer>
    <p>© 2026 ShopEase | Ecommerce Order Management System</p>
</footer>

</body>
</html>
