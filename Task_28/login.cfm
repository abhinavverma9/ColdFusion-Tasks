<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>
    <h2>Login</h2>
    <cfif structKeyExists(url, "error")>
        <p style="color:red;">Invalid credentials</p>
    </cfif>
    <form action="login_process.cfm" method="post">
        <label>Username:</label>
        <input type="text" name="username" required><br><br>
        <label>Password:</label>
        <input type="password" name="pwd" required><br><br>
        <button type="submit">Login</button>
    </form>
    <p><a href="index.cfm">Back to Home</a></p>
</body>
</html>