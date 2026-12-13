
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Amazon - Online Shopping</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #e3e6e6;
}

/* Main Navbar */
.navbar {
    background: #131921;
    color: white;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 15px 25px;
    gap: 20px;
}

.logo {
    font-size: 28px;
    font-weight: bold;
    color: white;
}

.logo span {
    color: #ff9900;
}

.location, .nav-item {
    font-size: 13px;
    cursor: pointer;
}

.location strong, .nav-item strong {
    display: block;
    font-size: 15px;
}

/* Search Bar */
.search {
    display: flex;
    flex: 1;
    height: 42px;
}

.search select {
    width: 65px;
    border: none;
    background: #e6e6e6;
    padding: 5px;
}

.search input {
    flex: 1;
    padding: 10px;
    border: none;
    font-size: 15px;
}

.search button {
    background: #febd69;
    border: none;
    padding: 0 18px;
    font-size: 20px;
    cursor: pointer;
}

/* Second Navbar */
.subnav {
    background: #232f3e;
    color: white;
    padding: 12px 25px;
}

.subnav a {
    color: white;
    text-decoration: none;
    margin-right: 25px;
    font-size: 14px;
}

/* Hero Section */
.hero {
    background: linear-gradient(120deg, #b8d8e8, #f7d7a8);
    margin: 15px;
    padding: 60px 40px;
    min-height: 260px;
    border-radius: 5px;
}

.hero h1 {
    font-size: 38px;
    color: #131921;
    margin-bottom: 15px;
}

.hero p {
    font-size: 18px;
    margin-bottom: 20px;
}

.hero button {
    background: #ff9900;
    border: none;
    padding: 12px 25px;
    border-radius: 4px;
    font-weight: bold;
    cursor: pointer;
}

/* Product Section */
.products {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
    padding: 15px;
}

.card {
    background: white;
    padding: 20px;
    border-radius: 5px;
    text-align: center;
    transition: 0.3s;
}

.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 5px 15px rgba(0,0,0,0.15);
}

.card img {
    width: 100%;
    height: 180px;
    object-fit: contain;
    margin: 15px 0;
}

.card h3 {
    color: #131921;
    margin-bottom: 10px;
}

.price {
    color: #b12704;
    font-size: 20px;
    font-weight: bold;
}

.card button {
    background: #ffd814;
    border: none;
    padding: 10px 20px;
    border-radius: 20px;
    margin-top: 12px;
    cursor: pointer;
}

/* Footer */
footer {
    background: #131921;
    color: white;
    text-align: center;
    padding: 25px;
    margin-top: 20px;
}

@media(max-width: 800px) {
    .navbar {
        flex-wrap: wrap;
    }

    .search {
        flex-basis: 100%;
        order: 3;
    }

    .products {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media(max-width: 500px) {
    .products {
        grid-template-columns: 1fr;
    }

    .hero h1 {
        font-size: 27px;
    }
}
</style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">

    <div class="logo">amazon<span>.</span></div>

    <div class="location">
        Deliver to
        <strong>India</strong>
    </div>

    <div class="search">
        <select>
            <option>All</option>
            <option>Electronics</option>
            <option>Fashion</option>
            <option>Books</option>
        </select>

        <input type="text" placeholder="Search Amazon products">

        <button>🔍</button>
    </div>

    <div class="nav-item">
        Hello, Sign in
        <strong>Account & Lists</strong>
    </div>

    <div class="nav-item">
        Returns
        <strong>& Orders</strong>
    </div>

    <div class="nav-item">
        🛒 Cart
    </div>

</div>

<!-- Sub Navbar -->
<div class="subnav">
    <a href="#">☰ All</a>
    <a href="#">Today's Deals</a>
    <a href="#">Customer Service</a>
    <a href="#">Electronics</a>
    <a href="#">Fashion</a>
    <a href="#">Books</a>
</div>

<!-- Hero Banner -->
<div class="hero">
    <h1>Welcome to Amazon Shopping!</h1>
    <p>Discover amazing products at great prices.</p>
    <button onclick="alert('Start Shopping!')">
        Shop Now
    </button>
</div>

<!-- Products -->
<div class="products">

    <div class="card">
        <h3>Latest Smartphones</h3>
        <img src="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400" alt="Smartphone">
        <p class="price">₹15,999</p>
        <button>Add to Cart</button>
    </div>

    <div class="card">
        <h3>Wireless Headphones</h3>
        <img src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400" alt="Headphones">
        <p class="price">₹2,499</p>
        <button>Add to Cart</button>
    </div>

    <div class="card">
        <h3>Smart Watches</h3>
        <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400" alt="Smartwatch">
        <p class="price">₹3,999</p>
        <button>Add to Cart</button>
    </div>

    <div class="card">
        <h3>Running Shoes</h3>
        <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400" alt="Shoes">
        <p class="price">₹1,999</p>
        <button>Add to Cart</button>
    </div>

</div>

<!-- Footer -->
<footer>
    <h3>Amazon Shopping</h3>
    <p>© 2026 Amazon Style Demo | Created by Suraj</p>
</footer>

</body>
</html>
