<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>New Guest Check-In</title>
    <style>
        body { background-color: #121212; color: white; font-family: 'Segoe UI', sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .form-container { background: #1e1e1e; padding: 40px; border-radius: 15px; border: 1px solid #ff8c00; width: 400px; }
        h2 { color: #ff8c00; text-align: center; }
        input { width: 100%; padding: 10px; margin: 10px 0; border-radius: 5px; border: 1px solid #333; background: #000; color: white; box-sizing: border-box; }
        .btn { width: 100%; padding: 12px; background: #ff8c00; border: none; color: black; font-weight: bold; cursor: pointer; border-radius: 5px; }
        .btn:hover { background: #e67e00; }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>📝 Guest Check-In</h2>
        <form action="BookingServlet" method="post">
            <input type="text" name="name" placeholder="Guest Full Name" required>
            <input type="text" name="contact" placeholder="Contact Number" required>
            <input type="text" name="proof" placeholder="ID Proof (e.g. Aadhar/Passport)" required>
            <input type="text" name="roomNo" placeholder="Room Number to Assign" required>
            <button type="submit" class="btn">Register & Assign Room</button>
        </form>
    </div>
</body>
</html>