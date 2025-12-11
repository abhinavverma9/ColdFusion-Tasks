<cfset auth = new Auth()>
<cfif NOT auth.hasRole(["admin","editor"])>
    <cflocation url="login.cfm" addtoken="false">
</cfif>

<cfset pageService = new PageService()>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Panel</title>
</head>
<body>
    <cfset currentUser = auth.getCurrentUser()>
    <h1>Admin Panel</h1>
    <p>Welcome, <cfoutput>#currentUser.username# (#currentUser.role#)</cfoutput> | <a href="logout.cfm">Logout</a> | <a href="index.cfm" target="_blank">View Site</a></p>

    <h3>Pages</h3>
    <a href="page_form.cfm">Add New Page</a>
    <br><br>

    <cfset qryPages = pageService.listPages()>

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