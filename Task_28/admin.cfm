<cfif NOT structKeyExists(session, "role") OR (session.role NEQ "admin" AND session.role NEQ "editor")>
    <cflocation url="login.cfm" addtoken="false">
</cfif>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Panel</title>
</head>
<body>
    <h1>Admin Panel</h1>
    <p>Welcome, <cfoutput>#session.username# (#session.role#)</cfoutput> | <a href="logout.cfm">Logout</a> | <a href="index.cfm" target="_blank">View Site</a></p>

    <h3>Pages</h3>
    <a href="page_form.cfm">Add New Page</a>
    <br><br>

    <cfquery name="qryPages">
        SELECT pageid, pagename, pagedescs FROM "page" ORDER BY pageid DESC
    </cfquery>

    <table border="1" cellpadding="5" cellspacing="0">
        <thead>
            <tr>
                <th>ID</th>
                <th>Page Name</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <cfoutput query="qryPages">
                <tr>
                    <td>#pageid#</td>
                    <td>#pagename#</td>
                    <td>
                        <a href="page_form.cfm?id=#pageid#">Edit</a>
                        | <a href="page_delete.cfm?id=#pageid#" onclick="return confirm('Are you sure?');">Delete</a>
                    </td>
                </tr>
            </cfoutput>
        </tbody>
    </table>
</body>
</html>