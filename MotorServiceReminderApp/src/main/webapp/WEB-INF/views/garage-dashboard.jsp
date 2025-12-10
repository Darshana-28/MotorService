<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page session="true" %>
<%
    com.r3sys.model.Garage garage = (com.r3sys.model.Garage) session.getAttribute("loggedGarage");
    if (garage == null) {
        response.sendRedirect("garage-login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Garage Dashboard</title>
    <link href="resources/assets/css/bootstrap.css" rel="stylesheet">
    <style>
        body {
            background-color: #f7f7f7;
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .dashboard {
            max-width: 700px;
            margin: 60px auto;
            padding: 30px;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        .dashboard img.header-img {
            width: 100%;
            height: auto;
            border-radius: 8px;
            margin-bottom: 25px;
        }

        .dashboard h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
        }

        .dashboard a {
            display: block;
            margin: 10px 0;
            font-size: 18px;
            text-decoration: none;
            padding: 12px;
            background-color: #007bff;
            color: #fff;
            border-radius: 8px;
            text-align: center;
            transition: background-color 0.3s ease;
        }

        .dashboard a:hover {
            background-color: #0056b3;
        }

        .btn-danger {
            background-color: #dc3545 !important;
        }

        .btn-danger:hover {
            background-color: #b52a37 !important;
        }
    </style>
</head>
<body>

<div class="dashboard">
    <!-- Updated image -->
    <img class="header-img" src="https://monomousumi.com/wp-content/uploads/Garage.jpg" alt="Garage Image">

    <h2>Welcome, <%= garage.getName() %>!</h2>

    <a href="garage-add-vehicle">Add Vehicle</a>
    <a href="garage-search-vehicle">Search Vehicle</a>
    <a href="garage-add-worklog">Add Work Log</a>
    <a href="garage-search-worklog">Search Vehicle Work Log</a>
    <a href="garage-view-nearby-expiry-logs">View Near Expiry Logs</a>
    
    <a href="GarageLogout" class="btn btn-danger">Logout</a>
</div>

</body>
</html>
