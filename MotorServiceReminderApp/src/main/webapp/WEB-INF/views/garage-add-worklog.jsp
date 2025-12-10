<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Work Log</title>
    <meta charset="ISO-8859-1">
    <link href="./resources/assets/css/bootstrap.css" rel="stylesheet" />
    <style>
    body, html {
        height: 100%;
        margin: 0;
        background: linear-gradient(to right, #e3f2fd, #ffffff);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .center-wrapper {
        height: 100%;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .form-container {
        width: 100%;
        max-width: 700px;  /* Reduced width */
        background: #ffffff;
        padding: 30px 40px;
        border-radius: 10px;
        box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
    }

    h2 {
        color: #0d47a1;
        margin-bottom: 30px;
        text-align: center;
    }

    label {
        font-weight: bold;
        color: #333;
    }

    .btn-primary {
        background-color: #1976d2;
        border: none;
        font-weight: bold;
    }

    .btn-primary:hover {
        background-color: #0d47a1;
    }

    .form-group {
        margin-bottom: 15px;
    }

    .form-control {
        width: 100%;
    }

    a {
        color: #1976d2;
        font-weight: bold;
        text-decoration: none;
    }

    a:hover {
        text-decoration: underline;
        color: #0d47a1;
    }
</style>

</head>
<body>

<div class="center-wrapper">
    <div class="form-container">
        <h2>Add Work Log</h2>

        <form action="SubmitAddWorkLog" method="post">
            <div class="form-group row">
                <label class="col-sm-3 col-form-label">Vehicle Number:</label>
                <div class="col-sm-9">
                    <input type="text" class="form-control" name="vehicleNo" required>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-sm-3 col-form-label">Service Title:</label>
                <div class="col-sm-9">
                    <input type="text" class="form-control" name="title" required>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-sm-3 col-form-label">Service Description:</label>
                <div class="col-sm-9">
                    <textarea class="form-control" name="description" rows="3" required></textarea>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-sm-3 col-form-label">Service Date:</label>
                <div class="col-sm-9">
                    <input type="date" class="form-control" name="date" required>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-sm-3 col-form-label">Service Time:</label>
                <div class="col-sm-9">
                    <input type="time" class="form-control" name="time" required>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-sm-3 col-form-label">Owner Email:</label>
                <div class="col-sm-9">
                    <input type="email" class="form-control" name="email" required>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-sm-3 col-form-label">Owner Contact:</label>
                <div class="col-sm-9">
                    <input type="text" class="form-control" name="contact" required>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-sm-3 col-form-label">Owner Address:</label>
                <div class="col-sm-9">
                    <input type="text" class="form-control" name="address" required>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-sm-3 col-form-label">Next Due Date:</label>
                <div class="col-sm-9">
                    <input type="date" class="form-control" name="dueDate" required>
                </div>
            </div>

            <div class="form-group row text-center">
                <div class="col-sm-12">
                    <button type="submit" class="btn btn-primary btn-block">Add Work Log</button>
                </div>
            </div>
        </form>

        <div class="text-center mt-3">
            <a href="garage-dashboard.jsp"> Back to Dashboard</a>
        </div>
    </div>
</div>

</body>
</html>
