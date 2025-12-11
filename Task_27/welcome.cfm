<cfif NOT application.objAuth.isLoggedIn()>
    <cflocation url="index.cfm" addtoken="false">
</cfif>

<!DOCTYPE html>
<html>
<head>
    <title>Task 27: Welcome</title>
    <link rel="stylesheet" href="css/welcome_style.css">
</head>
<body>

    <div class="welcome-box">
        <h1>Welcome to the Application!</h1>
        <p>You have successfully logged in.</p>
        <p>Hello, <strong><cfoutput>#application.objAuth.getUsername()#</cfoutput></strong>!</p>
        
        <a href="logout.cfm" class="logout-btn">Logout</a>
    </div>

</body>
</html>