
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Place Your Order | ShopEase</title>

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
    font-size: 15px;
}

.navbar a:hover {
    color: #38bdf8;
}

/* Main Container */
.container {
    max-width: 750px;
    margin: 45px auto;
    padding: 0 20px;
}

.order-card {
    background: white;
    padding: 35px 40px;
    border-radius: 12px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.07);
}

.order-card h2 {
    text-align: center;
    color: #172554;
    font-size: 28px;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: #64748b;
    margin-bottom: 30px;
}

/* Form Fields */
.form-group {
    margin-bottom: 20px;
}

label {
    display: block;
    font-weight: bold;
    margin-bottom: 8px;
    color: #334155;
}

input, textarea {
    width: 100%;
    padding: 13px;
    border: 1px solid #cbd5e1;
    border-radius: 7px;
    font-size: 15px;
    outline: none;
}

input:focus, textarea:focus {
    border-color: #2563eb;
    box-shadow: 0 0 5px rgba(37,99,235,0.2);
}

textarea {
    resize: vertical;
}

/* Submit Button */
button {
    width: 100%;
    padding: 15px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #1d4ed8;
    transform: translateY(-2px);
}

/* Footer */
footer {
    background: #172554;
    color: white;
    text-align: center;
    padding: 20px;
    margin-top: 50px;
}

/* Responsive Design */
@media(max-width: 600px) {
    .navbar {
        flex-direction: column;
        gap: 15px;
    }

    .order-card {
        padding: 25px 20px;
    }
}
</style>

</head>

<body>

<!-- Navigation Bar -->
<div class="navbar">

    <h2>Shop<span>Ease</span></h2>

    <div>
        <a href="index.jsp">Home</a>
        <a href="trackOrder">Track Order</a>
    </div>

</div>

<!-- Place Order Section -->
<div class="container">

    <div class="order-card">

        <h2>🛒 Place Your Order</h2>

        <p class="subtitle">
            Fill in your details to complete your order.
        </p>

        <!-- IMPORTANT: Keep Original Working URL -->
        <form action="placeOrder" method="post">

            <div class="form-group">
                <label>Customer Name:</label>

                <input type="text"
                       name="customerName"
                       placeholder="Enter your full name"
                       required>
            </div>

            <div class="form-group">
                <label>Mobile Number:</label>

                <input type="tel"
                       name="mobileNumber"
                       placeholder="Enter 10-digit mobile number"
                       pattern="[0-9]{10}"
                       maxlength="10"
                       required>
            </div>

            <div class="form-group">
                <label>Product Name:</label>

                <input type="text"
                       name="productName"
                       placeholder="Enter product name"
                       required>
            </div>

            <div class="form-group">
                <label>Product Quantity:</label>

                <input type="number"
                       name="quantity"
                       placeholder="Enter quantity"
                       min="1"
                       required>
            </div>

            <div class="form-group">
                <label>Delivery Address:</label>

                <textarea name="deliveryAddress"
                          rows="4"
                          placeholder="Enter your complete delivery address"
                          required></textarea>
            </div>

            <button type="submit">
                Place Order &nbsp; →
            </button>

        </form>

    </div>

</div>

<!-- Footer -->
<footer>
    <p>© 2026 ShopEase | Ecommerce Order Management System</p>
</footer>

</body>
</html>
