<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Search Guest</title>
<style>
    body { background-color: #121212; color: white; font-family: 'Segoe UI', sans-serif; text-align: center; }
    .search-box { margin-top: 80px; padding: 40px; border: 2px solid #ff8c00; display: inline-block; border-radius: 15px; background-color: #1e1e1e; }
    input { padding: 12px; width: 300px; border-radius: 5px; border: 1px solid #ccc; margin-bottom: 20px; }
    .btn { background-color: #ff8c00; color: black; border: none; padding: 12px 30px; cursor: pointer; font-weight: bold; border-radius: 5px; }
    .btn:hover { background-color: #e67e00; }
</style>
</head>
<body>
    <h1>Guest Directory Search</h1>
    <div class="search-box">
        <form action="SearchServlet" method="get">
            <input type="text" name="guestName" placeholder="Enter full or partial name..." required>
            <br>
            <button type="submit" class="btn">Search Database</button>
        </form>
    </div>
    <br><br>
    <a href="index.jsp" style="color: #ff8c00; text-decoration: none;">&larr; Back to Dashboard</a>
</body>
</html>