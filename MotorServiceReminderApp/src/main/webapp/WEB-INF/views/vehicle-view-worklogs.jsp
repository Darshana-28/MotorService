<%@ page import="java.util.List" %>
<%@ page import="com.r3sys.model.WorkLog" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Work Logs</title>
    <link href="./resources/assets/css/bootstrap.css" rel="stylesheet" />
    <style>
        body {
            background-color: #f2f4f8;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .container {
            margin: 60px auto;
            max-width: 95%;
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 12px 15px;
            border: 1px solid #dee2e6;
            text-align: center;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        tr:hover {
            background-color: #e9ecef;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>All Work Logs</h2>
        <%
            List<WorkLog> list = (List<WorkLog>) request.getAttribute("list");
            if (list != null && !list.isEmpty()) {
        %>
        <table>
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
            <%
                for (WorkLog log : list) {
            %>
            <tr>
                <td><%= log.getVehicleNo() %></td>
                <td><%= log.getTitle() %></td>
                <td><%= log.getDescription() %></td>
                <td><%= log.getDate() %></td>
                <td><%= log.getTime() %></td>
                <td><%= log.getEmail() %></td>
                <td><%= log.getContact() %></td>
                <td><%= log.getAddress() %></td>
                <td><%= log.getGarageContact() %></td>
                <td><%= log.getDueDate() %></td>
            </tr>
            <%
                }
            %>
        </table>
        <%
            } else {
        %>
        <p style="text-align:center; color: red;">No work logs found.</p>
        <%
            }
        %>
    </div>
</body>
</html>
