<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Vehicle Search Result</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #e0f7fa, #fefefe);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            padding: 40px 20px;
        }

        h2 {
            color: #2c3e50;
            margin-bottom: 25px;
        }

        .result-box {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(8px);
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            padding: 25px 30px;
            width: 90%;
            max-width: 500px;
            text-align: left;
            transition: transform 0.3s ease;
        }

        .result-box:hover {
            transform: scale(1.02);
        }

        .result-box p {
            margin: 10px 0;
            font-size: 16px;
        }

        .result-box strong {
            color: #34495e;
        }

        .not-found {
            color: #e74c3c;
            font-weight: bold;
            background: #ffeaea;
            padding: 15px 25px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .btn-link {
            display: inline-block;
            margin-top: 20px;
            margin-right: 10px;
            padding: 10px 20px;
            background-color: #3498db;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
            transition: background-color 0.3s ease;
        }

        .btn-link:hover {
            background-color: #2980b9;
        }

        .btn-container {
            margin-top: 20px;
        }
    </style>
</head>
<body>

    <h2>Vehicle Search Result</h2>

    <%
        com.r3sys.model.Vehicle vehicle = (com.r3sys.model.Vehicle) request.getAttribute("vehicle");
        if (vehicle != null) {
    %>
        <div class="result-box">
            <p><strong>Vehicle No:</strong> <%= vehicle.getVehicleNo() %></p>
            <p><strong>Name:</strong> <%= vehicle.getName() %></p>
            <p><strong>Owner Name:</strong> <%= vehicle.getOwnerName() %></p>
            <p><strong>Contact:</strong> <%= vehicle.getContact() %></p>
            <p><strong>Email:</strong> <%= vehicle.getEmail() %></p>
            <p><strong>Address:</strong> <%= vehicle.getAddress() %></p>
        </div>
    <%
        } else {
    %>
        <div class="not-found">Vehicle not found.</div>
    <%
        }
    %>

    <div class="btn-container">
        <a href="admin-search-vehicle" class="btn-link">Search Another Vehicle</a>
        <a href="admin-dashboard" class="btn-link">Back to Dashboard</a>
    </div>

</body>
</html>
