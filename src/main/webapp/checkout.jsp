<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Guest Checkout</title>
    <style>
        body { background-color: #121212; color: #e0e0e0; font-family: 'Segoe UI', sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .checkout-card { background: #1e1e1e; padding: 40px; border-radius: 15px; border: 1px solid #ff4444; width: 400px; text-align: center; }
        h2 { color: #ff4444; margin-bottom: 25px; }
        input { width: 100%; padding: 12px; margin-bottom: 20px; border-radius: 5px; border: 1px solid #333; background: #000; color: white; box-sizing: border-box; }
        .btn-confirm { background: #ff4444; color: white; border: none; padding: 15px; width: 100%; border-radius: 5px; cursor: pointer; font-weight: bold; font-size: 1rem; }
        .btn-confirm:hover { background: #cc0000; transform: scale(1.02); }
        .back { display: block; margin-top: 20px; color: #aaa; text-decoration: none; font-size: 0.9rem; }
    </style>
</head>
<body>
    <div class="checkout-card">
        <h2>🚪 Guest Checkout</h2>
        <form action="CheckoutServlet" method="post">
            <input type="text" name="guestId" placeholder="Enter Guest ID (e.g. 9)" required>
            <input type="text" name="roomNo" placeholder="Enter Room Number" required>
            <button type="submit" class="btn-confirm">Complete Checkout</button>
        </form>
        <a href="index.jsp" class="back">← Return to Dashboard</a>
    </div>
</body>
</html>