<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login - Motor Service Reminder</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #e6ecf3, #cfd9e8);
            text-align: center;
            padding-top: 100px;
            margin: 0;
        }

        h2 {
            color: #2c3e50;
            margin-bottom: 30px;
        }

        .login-box {
            background-color: #ffffff;
            display: inline-block;
            padding: 35px 45px;
            border-radius: 12px;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.1);
            margin-top: 20px;
        }

        form {
            width: 320px;
            margin: 0 auto;
        }

        label {
            display: block;
            margin-top: 18px;
            font-weight: bold;
            color: #34495e;
            text-align: left;
        }

        input[type="text"],
        input[type="password"],
        input[type="email"] {
            width: 100%;
            padding: 10px;
            margin-top: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
        }

        button[type="submit"] {
            background-color: #007BFF;
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            margin-top: 25px;
            width: 100%;
        }

        button[type="submit"]:hover {
            background-color: #0056b3;
        }

        .back-link {
            display: block;
            margin-top: 20px;
            text-decoration: none;
            color: #007BFF;
            font-size: 14px;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        .error {
            color: red;
            margin-top: 10px;
        }
    </style>
</head>
<body>

    <h2>Admin Login</h2>

    <div class="login-box">
        <form action="AdminSubmitLogin" method="post">
            <label>Email:</label>
            <input type="email" name="email" required>

            <label>Password:</label>
            <input type="password" name="password" required>

            <button type="submit">Login</button>

            <a href="<%= request.getContextPath() %>/" class="back-link">← Back to Home</a>
        </form>

        <% String error = (String) request.getAttribute("error");
           if (error != null) { %>
           <p class="error"><%= error %></p>
        <% } %>
    </div>

</body>
</html>
