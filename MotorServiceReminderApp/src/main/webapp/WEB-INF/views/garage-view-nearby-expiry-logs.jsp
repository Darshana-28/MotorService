<%@ page import="java.util.*, com.r3sys.model.WorkLog" %>
<!DOCTYPE html>
<html>
<head>
    <title>Nearby Expiry Work Logs</title>
    <link href="./resources/assets/css/bootstrap.css" rel="stylesheet" />
    <style>
        body {
            background-color: #f2f2f2;
        }
        .log-card {
            background-color: #fff;
            border: 1px solid #ddd;
            padding: 20px;
            margin-bottom: 15px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .container {
            max-width: 800px;
            margin-top: 40px;
        }
    </style>
</head>
<body>
    <div class="container mx-auto">
        <h2 class="text-center mb-4">Nearby Expiry Work Logs</h2>

        <%
            List<WorkLog> list = (List<WorkLog>) request.getAttribute("list");
            if (list != null && list.size() > 0) {
                for (WorkLog log : list) {
        %>
            <div class="log-card">
                <p><strong>Vehicle No:</strong> <%= log.getVehicleNo() %></p>
                <p><strong>Title:</strong> <%= log.getTitle() %></p>
                <p><strong>Description:</strong> <%= log.getDescription() %></p>
                <p><strong>Due Date:</strong> <%= log.getDueDate() %></p>
            </div>
        <%
                }
            } else {
        %>
            <p class="text-center text-danger">No nearby expiry logs found.</p>
        <%
            }
        %>
    </div>
</body>
</html>
