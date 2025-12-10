<!DOCTYPE html>
<html>
<head>
    <title>Delete Garage</title>
</head>
<body>
    <h2>Delete Garage</h2>

    <form action="SubmitDeleteGarage" method="post">
        <label>Enter Garage Name:</label>
        <input type="text" name="name" required />
        <input type="submit" value="Delete" />
    </form>

    

    <form action="admin-dashboard" method="get">
        <input type="submit" value="Back to Dashboard" />
    </form>
</body>
</html>
