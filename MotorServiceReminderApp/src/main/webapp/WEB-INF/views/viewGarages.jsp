<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.r3sys.model.Garage" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Garages</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f0f8ff 0%, #dbefff 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .container {
            backdrop-filter: blur(10px);
            background-color: rgba(255, 255, 255, 0.8);
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.15);
            width: 95%;
            max-width: 1100px;
        }

        h1 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 10px 12px;
            text-align: center;
            border: 1px solid #ccc;
            background-color: #ffffffee;
        }

        th {
            background-color: #3498db;
            color: white;
        }

        td a {
            color: #e74c3c;
            font-weight: bold;
            text-decoration: none;
        }

        td a:hover {
            text-decoration: underline;
        }

        .btn-back {
            display: inline-block;
            margin-top: 25px;
            padding: 10px 20px;
            background-color: #27ae60;
            color: #fff;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }

        .btn-back:hover {
            background-color: #219150;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>All Registered Garages</h1>

        <table>
            <tr>
                <th>Name</th>
                <th>Contact</th>
                <th>Email</th>
                <th>Address</th>
                <th>Pincode</th>
                <th>Latitude</th>
                <th>Longitude</th>
                <th>Action</th>
            </tr>

            <%
                List<Garage> allGarages = (List<Garage>) request.getAttribute("allGarages");
                if (allGarages != null) {
                    for (Garage g : allGarages) {
            %>
            <tr>
                <td><%= g.getName() %></td>
                <td><%= g.getContact() %></td>
                <td><%= g.getEmail() %></td>
                <td><%= g.getAddress() %></td>
                <td><%= g.getPincode() %></td>
                <td><%= g.getLatitude() %></td>
                <td><%= g.getLongitude() %></td>
                <td><a href="deleteGarage?name=<%= g.getName() %>">Delete</a></td>
            </tr>
            <%
                    }
                }
            %>
        </table>

        <a href="admin-dashboard" class="btn-back">Back to Dashboard</a>
    </div>
</body>
</html>
