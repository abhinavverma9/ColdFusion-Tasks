<!DOCTYPE html>
<html>
<head>
    <title>Task 27: Login</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 50px; background-color: #f4f4f4; }
        .login-box { 
            background: white; 
            padding: 30px; 
            max-width: 400px; 
            margin: 0 auto; 
            border-radius: 5px; 
            box-shadow: 0 0 10px rgba(0,0,0,0.1); 
        }
        input[type="text"], input[type="password"] { 
            width: 100%; 
            padding: 10px; 
            margin: 10px 0; 
            box-sizing: border-box; 
        }
        button { 
            width: 100%; 
            padding: 10px; 
            background-color: #007bff; 
            color: white; 
            border: none; 
            cursor: pointer; 
        }
        button:hover { background-color: #0056b3; }
        .error { color: red; text-align: center; margin-bottom: 10px; }
    </style>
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