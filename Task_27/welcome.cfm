<!DOCTYPE html>
<html>
<head>
    <title>Task 27: Welcome</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 50px; text-align: center; }
        .welcome-box {
            border: 1px solid #ccc;
            padding: 50px;
            display: inline-block;
            background-color: #e9ffe9;
            border-radius: 10px;
        }
        .logout-btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #dc3545;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .logout-btn:hover { background-color: #c82333; }
    </style>
</head>
<body>

    <div class="welcome-box">
        <h1>Welcome to the Application!</h1>
        <p>You have successfully logged in.</p>
        <p>Hello, <strong><cfoutput>#session.username#</cfoutput></strong>!</p>
        
        <a href="logout.cfm" class="logout-btn">Logout</a>
    </div>

</body>
</html>