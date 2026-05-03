<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Hotel Management Pro Dashboard</title>
    <style>
        :root { --primary: #ff8c00; --bg: #121212; --card: #1e1e1e; --text: #e0e0e0; }
        body { margin: 0; display: flex; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: var(--bg); color: var(--text); }
        
        /* Sidebar Navigation */
        .sidebar { width: 260px; height: 100vh; background: #000; padding: 25px; border-right: 1px solid #333; position: fixed; }
        .sidebar h2 { color: var(--primary); font-size: 1.4rem; margin-bottom: 40px; text-transform: uppercase; letter-spacing: 2px; }
        .nav-item { display: block; padding: 15px; color: #aaa; text-decoration: none; border-radius: 8px; transition: 0.3s; margin-bottom: 10px; font-weight: 500; }
        .nav-item:hover { background: var(--primary); color: #000; transform: translateX(10px); }
        
        /* Main Content Area */
        .main-content { margin-left: 300px; padding: 50px; width: calc(100% - 300px); }
        .header { border-bottom: 1px solid #333; padding-bottom: 20px; margin-bottom: 40px; }
        .header h1 { margin: 0; font-weight: 300; }
        
        /* Information Cards */
        .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 25px; }
        .card { background: var(--card); padding: 30px; border-radius: 15px; border-top: 4px solid var(--primary); transition: 0.3s; }
        .card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.5); }
        .card h3 { color: var(--primary); margin-top: 0; }
        .status-dot { height: 10px; width: 10px; background-color: #00ff00; border-radius: 50%; display: inline-block; margin-right: 10px; }
    </style>
</head>
<body>
    <!-- Inside your Sidebar Div -->
<nav class="sidebar">
    <h2>HMS Admin</h2>
    <a href="index.jsp" class="nav-item">📊 Dashboard</a>
    <a href="RoomServlet" class="nav-item">🛏️ Room Status</a>
    <a href="checkin.jsp" class="nav-item">📝 New Booking</a>
    <a href="searchGuest.jsp" class="nav-item">🔍 Search Guest</a>
    <!-- New Checkout Link -->
    <a href="checkout.jsp" class="nav-item" style="color: #ff4444; border: 1px solid #ff4444; margin-top: 20px;">🚪 Checkout</a>
</nav>

    <main class="main-content">
        <div class="header">
            <h1>HMS Management Suite v2.0</h1>
            <p><span class="status-dot"></span> System Status: Connected to MySQL</p>
        </div>

        <div class="grid">
            <div class="card">
                <h3>Architecture</h3>
                <p>Model-View-Controller (MVC) implementation using Java Servlets & JSPs.</p>
            </div>
            <div class="card">
                <h3>Security</h3>
                <p>Utilizing SQL Prepared Statements to prevent SQL Injection attacks.</p>
            </div>
            <div class="card">
                <h3>Backend</h3>
                <p>Running on Apache Tomcat 10.1 with JDBC Driver 9.x.</p>
            </div>
        </div>
    </main>
</body>
</html>