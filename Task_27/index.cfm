<!DOCTYPE html>
<html>
<head>
    <title>Task 27: Login</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <cfparam name="errorMessage" default="">

    <cfif structKeyExists(form, "submitLogin")>
        <cfif form.username eq "admin" AND form.password eq "admin">
            <cfset session.isLoggedIn = true>
            <cfset session.username = form.username>
            <cflocation url="welcome.cfm" addtoken="false">
        <cfelse>
            <cfset errorMessage = "Invalid username or password. Try admin/admin.">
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