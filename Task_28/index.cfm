<!DOCTYPE html>
<html>
<head>
    <title>Simple CMS</title>
</head>
<body>
    <h1>Welcome to the Simple CMS</h1>

    <h3>Pages</h3>
    <ul>
        <cfquery name="qryPages">
            SELECT pageid, pagename FROM "page" ORDER BY pagename ASC
        </cfquery>
        <cfoutput query="qryPages">
            <li><a href="page.cfm?id=#pageid#">#pagename#</a></li>
        </cfoutput>
    </ul>

    <p><a href="login.cfm">Admin Login</a></p>

    <cfif structKeyExists(session, "username")>
        <p>Logged in as: <cfoutput>#session.username#</cfoutput> | <a href="logout.cfm">Logout</a></p>
    </cfif>
</body>
</html>