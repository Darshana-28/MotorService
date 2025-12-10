<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <title>Vehicle Dashboard</title>
    <link href="./resources/assets/css/bootstrap.css" rel="stylesheet" />
    <style>
        body {
            background-color: #f7f9fc;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .dashboard-container {
            max-width: 500px;
            margin: 100px auto;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            text-align: center;
        }

        h2 {
            margin-bottom: 25px;
            color: #343a40;
        }

        ul {
            list-style-type: none;
            padding: 0;
        }

        ul li {
            margin: 15px 0;
        }

        ul li a {
            display: inline-block;
            width: 100%;
            padding: 10px;
            background-color: #007bff;
            color: white;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 500;
            transition: background-color 0.3s ease;
        }

        ul li a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

    <div class="dashboard-container">
        <h2>Welcome to Vehicle Dashboard</h2>

        <ul>
            <li><a href="vehicle-view-worklogs">View All Work Logs</a></li>
            <li><a href="vehicle-view-expiry">Work Logs Expiring in 1 Month</a></li>
            <li><a href="vehicle-view-expired-logs">Expired Work Logs</a></li>
            <li><a href="vehicle-logout">Logout</a></li>
        </ul>
    </div>

</body>
</html>
