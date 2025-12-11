<!DOCTYPE html>
<html>
<head>
    <title>Task 27: Login</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <cfparam name="errorMessage" default="">

    <cfif structKeyExists(form, "submitLogin")>
        <cfif application.objAuth.login(form.username, form.password)>
            <cflocation url="welcome.cfm" addtoken="false">
        <cfelse>
            <cfset errorMessage = "Invalid username or password.">
        </cfif>
    </cfif>

    <div class="login-box">
        <h2 style="text-align:center">Login</h2>
        
        <cfif len(errorMessage)>
            <div class="error"><cfoutput>#errorMessage#</cfoutput></div>
        </cfif>

        <form method="post" action="index.cfm">
            <label for="username">Username</label>
            <input type="text" name="username" id="username" placeholder="Enter username (admin)" required>

            <label for="password">Password</label>
            <input type="password" name="password" id="password" placeholder="Enter password (admin)" required>

            <button type="submit" name="submitLogin">Login</button>
        </form>
    </div>

</body>
</html>