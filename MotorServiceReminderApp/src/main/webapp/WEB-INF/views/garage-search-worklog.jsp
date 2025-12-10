<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.r3sys.model.WorkLog" %>
<!DOCTYPE html>
<html>
<head>
    <title>Search Vehicle Work Logs</title>
    <link href="./resources/assets/css/bootstrap.css" rel="stylesheet" />

    <style>
        body {
            background: linear-gradient(to right, #e3f2fd, #ffffff);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 40px;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            background: #fff;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
        }

        h2, h3 {
            text-align: center;
            color: #0d47a1;
        }

        label {
            font-weight: bold;
            margin-top: 10px;
        }

        .form-control {
            margin-bottom: 15px;
        }

        .btn-primary {
            background-color: #1976d2;
            border: none;
            font-weight: bold;
        }

        .btn-primary:hover {
            background-color: #0d47a1;
        }

        .log-card {
            border: 1px solid #ccc;
            border-left: 6px solid #1976d2;
            border-radius: 6px;
            padding: 15px 20px;
            margin: 15px 0;
            background: #f9f9f9;
        }

        .log-card p {
            margin: 6px 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Search Work Logs by Vehicle Number</h2>
        <form action="garage-search-worklog" method="get">
            <div class="form-group">
                <label for="vehicleNo">Enter Vehicle Number:</label>
                <input type="text" id="vehicleNo" name="vehicleNo"
                       class="form-control"
                       value="<%= request.getAttribute("vehicleNo") != null ? request.getAttribute("vehicleNo") : "" %>" required />
            </div>
            <div class="text-center">
    <input type="submit" value="Search" />
</div>
        </form>

        <%
            List<WorkLog> logs = (List<WorkLog>) request.getAttribute("logs");
            String vehicleNo = (String) request.getAttribute("vehicleNo");

            if (logs != null && !logs.isEmpty()) {
        %>
            <h3>Results for Vehicle No: <%= vehicleNo %></h3>
            <% for (WorkLog log : logs) { %>
                <div class="log-card">
                    <p><strong>Title:</strong> <%= log.getTitle() %></p>
                    <p><strong>Description:</strong> <%= log.getDescription() %></p>
                    <p><strong>Date:</strong> <%= log.getDate() %></p>
                    <p><strong>Time:</strong> <%= log.getTime() %></p>
                    <p><strong>Email:</strong> <%= log.getEmail() %></p>
                    <p><strong>Contact:</strong> <%= log.getContact() %></p>
                    <p><strong>Address:</strong> <%= log.getAddress() %></p>
                    <p><strong>Due Date:</strong> <%= log.getDueDate() %></p>
                </div>
            <% } %>
        <%
            } else if(vehicleNo != null) {
        %>
            <p class="text-center text-danger mt-3">No work logs found for vehicle number: <strong><%= vehicleNo %></strong></p>
        <%
            }
        %>
    </div>
</body>
</html>
