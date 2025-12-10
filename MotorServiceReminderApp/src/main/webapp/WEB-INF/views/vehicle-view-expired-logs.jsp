<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="java.util.*, com.r3sys.model.WorkLog, java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
<head>
    <title>Expired Work Logs</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            background-color: #f9f9f9;
        }
        h2 {
            color: #b30000;
            margin-bottom: 20px;
        }
        .log-card {
            background-color: #fff;
            border: 1px solid #ccc;
            border-left: 5px solid red;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 15px;
            box-shadow: 2px 2px 6px rgba(0,0,0,0.1);
        }
        .log-card p {
            margin: 5px 0;
        }
    </style>
</head>
<body>

<h2>Expired Work Logs</h2>

<%
    List<WorkLog> list = (List<WorkLog>) request.getAttribute("list");
    if (list != null && !list.isEmpty()) {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        for (WorkLog log : list) {
%>
    <div class="log-card">
        <p><strong>Title:</strong> <%= log.getTitle() %></p>
        <p><strong>Description:</strong> <%= log.getDescription() %></p>
        <p><strong>Vehicle No:</strong> <%= log.getVehicleNo() %></p>
        <p><strong>Garage Contact:</strong> <%= log.getGarageContact() %></p>
        <p><strong>Due Date:</strong> <%= sdf.format(log.getDueDate()) %></p>
    </div>
<%
        }
    } else {
%>
    <p>No expired work logs found.</p>
<%
    }
%>

</body>
</html>
