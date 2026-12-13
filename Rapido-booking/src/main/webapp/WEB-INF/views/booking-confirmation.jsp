
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Rapido - Booking Confirmed</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #f5f5f5;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
}

.confirmation-card {
    width: 100%;
    max-width: 480px;
    background: white;
    padding: 40px 30px;
    border-radius: 15px;
    text-align: center;
    box-shadow: 0 5px 25px rgba(0,0,0,0.1);
}

.logo {
    font-size: 30px;
    font-weight: bold;
    margin-bottom: 30px;
}

.logo span {
    color: #f5c400;
}

.success-icon {
    width: 75px;
    height: 75px;
    background: #e7f8ec;
    color: #28a745;
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 40px;
    margin: 0 auto 20px;
}

h2 {
    color: #222;
    margin-bottom: 12px;
}

.subtitle {
    color: #777;
    font-size: 14px;
    margin-bottom: 30px;
    line-height: 1.5;
}

.booking-details {
    background: #fafafa;
    border: 1px solid #eee;
    border-radius: 10px;
    padding: 20px;
    text-align: left;
}

.detail-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;
    padding: 14px 0;
    border-bottom: 1px solid #eee;
}

.detail-row:last-child {
    border-bottom: none;
}

.detail-row span {
    color: #777;
    font-size: 14px;
}

.detail-row strong {
    color: #222;
    font-size: 14px;
    text-align: right;
    overflow-wrap: anywhere;
}

.status {
    color: #28a745 !important;
}

.home-btn {
    display: block;
    margin-top: 25px;
    padding: 14px;
    background: #f5c400;
    color: #111;
    text-decoration: none;
    font-weight: bold;
    border-radius: 8px;
    transition: 0.3s;
}

.home-btn:hover {
    background: #e5b600;
}

.footer {
    margin-top: 25px;
    color: #999;
    font-size: 12px;
}

@media (max-width: 480px) {
    .confirmation-card {
        padding: 30px 20px;
    }
}
</style>

</head>

<body>

<div class="confirmation-card">

    <div class="logo">
        RAPIDO<span>.</span>
    </div>

    <div class="success-icon">
        &#10003;
    </div>

    <h2>Booking Confirmed!</h2>

    <p class="subtitle">
        Your booking request has been processed successfully.
        Thank you for choosing Rapido!
    </p>

    <div class="booking-details">

        <div class="detail-row">
            <span>Customer Name</span>
            <strong>${bookingResponse.customerName}</strong>
        </div>

        <div class="detail-row">
            <span>Booking ID</span>
            <strong>${bookingResponse.bookingId}</strong>
        </div>

        <div class="detail-row">
            <span>Driver Name</span>
            <strong>${bookingResponse.driverName}</strong>
        </div>

        <div class="detail-row">
            <span>Booking Status</span>
            <strong class="status">
                ${bookingResponse.bookingStatus}
            </strong>
        </div>

        <div class="detail-row">
            <span>Message</span>
            <strong>${bookingResponse.message}</strong>
        </div>

    </div>

    <a href="${pageContext.request.contextPath}/home"
       class="home-btn">
        BACK TO HOME
    </a>

    <div class="footer">
        Thank you for riding with Rapido!
    </div>

</div>

</body>
</html>
