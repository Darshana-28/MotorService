<!DOCTYPE html>
<html>
<head>
    <title>Vehicle Login</title>
    <link href="./resources/assets/css/bootstrap.css" rel="stylesheet" />
    <style>
        body {
            background-color: #f4f4f4;
            font-family: Arial, sans-serif;
        }

        .login-container {
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
            max-width: 400px;
            margin: 100px auto;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #343a40;
        }

        .form-group label {
            font-weight: 600;
        }

        .form-control {
            margin-bottom: 15px;
        }

        .btn-login {
            width: 100%;
        }
    </style>
</head>
<body>

    <div class="login-container">
        <h2>Vehicle Login</h2>
        <form action="vehicle-login-check" method="post">
            <div class="form-group">
                <label for="vehicleNo">Vehicle Number:</label>
                <input type="text" class="form-control" id="vehicleNo" name="vehicleNo" required>
            </div>

            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" class="form-control" id="password" name="password" required>
            </div>

            <input type="submit" class="btn btn-primary btn-login" value="Login">
        </form>
    </div>

</body>
</html>
