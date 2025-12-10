<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <title>Vehicle Search Result</title>
    <style>
        body {
            background: linear-gradient(to right, #e0f7fa, #ffffff);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 600px;
            margin: 80px auto;
            background-color: #ffffff;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #00796b;
            margin-bottom: 25px;
        }

        .info {
            margin-bottom: 15px;
            font-size: 16px;
            color: #333;
        }

        .label {
            font-weight: bold;
            color: #004d40;
        }

        .not-found {
            color: red;
            font-weight: bold;
            text-align: center;
            font-size: 18px;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Vehicle Search Result</h2>

    <%
        com.r3sys.model.Vehicle vehicle = (com.r3sys.model.Vehicle) request.getAttribute("vehicle");
        if (vehicle != null) {
    %>
        <p class="info"><span class="label">Vehicle No:</span> <%= vehicle.getVehicleNo() %></p>
        <p class="info"><span class="label">Owner Name:</span> <%= vehicle.getOwnerName() %></p>
        <p class="info"><span class="label">Contact:</span> <%= vehicle.getContact() %></p>
        <p class="info"><span class="label">Email:</span> <%= vehicle.getEmail() %></p>
        <p class="info"><span class="label">Address:</span> <%= vehicle.getAddress() %></p>
    <%
        } else {
    %>
        <p class="not-found">Vehicle not found!</p>
    <%
        }
    %>
</div>

</body>
</html>
