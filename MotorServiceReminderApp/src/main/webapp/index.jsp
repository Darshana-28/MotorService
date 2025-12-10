<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Motor Service Reminder App</title>
    <link rel="stylesheet" href="resources/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        html, body {
            margin: 0;
            padding: 0;
            height: 100%;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background: url('https://images.homify.com/v1444311900/p/photo/image/984046/garage.jpg') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .overlay {
            background-color: rgba(0, 0, 0, 0.5);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.7);
            text-align: center;
            color: white;
            max-width: 400px;
            width: 90%;
        }

        .overlay h1 {
            font-size: 32px;
            margin-bottom: 30px;
            text-shadow: 2px 2px 6px #000;
        }

        .btn-custom {
            display: block;
            margin: 15px 0;
            padding: 12px;
            font-size: 18px;
            font-weight: bold;
            border-radius: 8px;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .btn-admin {
            background-color: #007bff;
            color: white;
        }

        .btn-garage {
            background-color: #28a745;
            color: white;
        }

        .btn-vehicle {
            background-color: #17a2b8;
            color: white;
        }

        .btn-custom:hover {
            opacity: 0.9;
            transform: translateY(-2px);
        }

        i {
            margin-right: 10px;
        }

        @media (max-width: 576px) {
            .overlay h1 {
                font-size: 24px;
            }

            .btn-custom {
                font-size: 16px;
                padding: 10px;
            }
        }
    </style>
</head>
<body>
    <div class="overlay">
        <h1><i class="fas fa-tools"></i> Motor Service Reminder</h1>
        <a href="admin-login" class="btn-custom btn-admin">
            <i class="fas fa-user-shield"></i> Admin Login
        </a>
        <a href="garage-login" class="btn-custom btn-garage">
            <i class="fas fa-warehouse"></i> Garage Login
        </a>
        <a href="vehicle-login" class="btn-custom btn-vehicle">
            <i class="fas fa-car"></i> Vehicle Login
        </a>
    </div>
</body>
</html>
