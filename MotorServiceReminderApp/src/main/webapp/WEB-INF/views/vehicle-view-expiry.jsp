<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.r3sys.model.WorkLog" %>

<html>
<head>
    <title>Upcoming Expiry Work Logs</title>
    <link rel="stylesheet" href="resources/assets/css/bootstrap.css" />
    <style>
        body {
            background-color: #f4f6f9;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .container {
            margin-top: 60px;
            background-color: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: 600;
            color: #343a40;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead th {
            background-color: #007bff;
            color: white;
            text-align: center;
            vertical-align: middle;
        }

        td, th {
            text-align: center;
            padding: 10px;
        }

        tbody tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        tbody tr:hover {
            background-color: #e2e6ea;
        }

        .btn-primary {
            margin-top: 20px;
            display: block;
            width: fit-content;
            padding: 10px 20px;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Upcoming Expiry Work Logs (Within 1 Month)</h2>

    <table class="table table-bordered">
        <thead>
        <tr>
            <th>Vehicle No</th>
            <th>Title</th>
            <th>Description</th>
            <th>Date</th>
            <th>Time</th>
            <th>Email</th>
            <th>Contact</th>
            <th>Address</th>
            <th>Garage Contact</th>
            <th>Due Date</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<WorkLog> list = (List<WorkLog>) request.getAttribute("list");
            if (list != null && !list.isEmpty()) {
                for (WorkLog w : list) {
        %>
        <tr>
            <td><%= w.getVehicleNo() %></td>
            <td><%= w.getTitle() %></td>
            <td><%= w.getDescription() %></td>
            <td><%= w.getDate() %></td>
            <td><%= w.getTime() %></td>
            <td><%= w.getEmail() %></td>
            <td><%= w.getContact() %></td>
            <td><%= w.getAddress() %></td>
            <td><%= w.getGarageContact() %></td>
            <td><%= w.getDueDate() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="10" style="text-align: center; color: red;">No upcoming expiry work logs found.</td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>

    <a href="vehicle-dashboard" class="btn btn-primary">Back to Dashboard</a>
</div>
</body>
</html>
