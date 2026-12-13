
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rapido - Book Your Ride</title>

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

        .booking-container {
            width: 100%;
            max-width: 480px;
            background: white;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.1);
        }

        .logo {
            text-align: center;
            font-size: 32px;
            font-weight: bold;
            color: #111;
            margin-bottom: 10px;
        }

        .logo span {
            color: #f5c400;
        }

        h2 {
            text-align: center;
            margin-bottom: 8px;
            color: #222;
        }

        .subtitle {
            text-align: center;
            color: #777;
            margin-bottom: 30px;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
        }

        input, select {
            width: 100%;
            padding: 13px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 15px;
            outline: none;
            transition: 0.3s;
        }

        input:focus, select:focus {
            border-color: #f5c400;
            box-shadow: 0 0 5px rgba(245,196,0,0.3);
        }

        .book-btn {
            width: 100%;
            padding: 15px;
            background: #f5c400;
            color: #111;
            border: none;
            border-radius: 8px;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .book-btn:hover {
            background: #e5b600;
            transform: translateY(-2px);
        }

        @media (max-width: 500px) {
            .booking-container {
                padding: 25px 20px;
            }
        }
    </style>
</head>

<body>

    <div class="booking-container">

        <div class="logo">RAPIDO<span>.</span></div>

        <h2>Book Your Ride</h2>
        <p class="subtitle">Your ride, your way. Let's go!</p>

        <form action="booking/book" method="post">

            <div class="form-group">
                <label>Customer Name</label>
                <input type="text"
                       name="customerName"
                       placeholder="Enter your name"
                       required>
            </div>

            <div class="form-group">
                <label>Pickup Location</label>
                <input type="text"
                       name="pickupLocation"
                       placeholder="Enter pickup location"
                       required>
            </div>

            <div class="form-group">
                <label>Drop Location</label>
                <input type="text"
                       name="dropLocation"
                       placeholder="Enter destination"
                       required>
            </div>

            <div class="form-group">
                <label>Vehicle Type</label>
                <select name="vehicleType" required>
                    <option value="">Select Vehicle</option>
                    <option value="Bike">Bike</option>
                    <option value="Auto">Auto</option>
                    <option value="Cab">Cab</option>
                </select>
            </div>

            <div class="form-group">
                <label>Estimated Fare (₹)</label>
                <input type="number"
                       name="estimatedFare"
                       placeholder="Enter estimated fare"
                       min="0"
                       step="0.01"
                       required>
            </div>

            <button type="submit" class="book-btn">
                BOOK RIDE
            </button>

        </form>

    </div>

</body>
</html>
