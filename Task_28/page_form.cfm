<cfif NOT structKeyExists(session, "role") OR (session.role NEQ "admin" AND session.role NEQ "editor")>
    <cflocation url="login.cfm" addtoken="false">
</cfif>

<cfset pageid = 0>
<cfset pagename = "">
<cfset pagedescs = "">
<cfset formTitle = "Add New Page">

<cfif structKeyExists(url, "id") AND isNumeric(url.id)>
    <cfset pageid = url.id>
    <cfquery name="qryPage">
        SELECT pagename, pagedescs
        FROM "page"
        WHERE pageid = <cfqueryparam value="#pageid#" cfsqltype="cf_sql_integer">
    </cfquery>
    <cfif qryPage.recordCount EQ 1>
        <cfset pagename = qryPage.pagename>
        <cfset pagedescs = qryPage.pagedescs>
        <cfset formTitle = "Edit Page">
    <cfelse>
        <cfset pageid = 0>
    </cfif>
</cfif>

<!DOCTYPE html>
<html>
<head>
    <title><cfoutput>#formTitle#</cfoutput></title>
</head>
<body>
    <cfoutput>
    <h1>#formTitle#</h1>
    <p>Welcome, #session.username# (#session.role#) | <a href="logout.cfm">Logout</a> | <a href="admin.cfm">Back to Admin</a></p>

    <form action="page_save.cfm" method="post">
        <input type="hidden" name="pageid" value="#pageid#">
        <label>Page Name:</label><br>
        <input type="text" name="pagename" value="#pagename#" size="50" required><br><br>
        <label>Page Description:</label><br>
        <textarea name="pagedescs" rows="10" cols="80">#pagedescs#</textarea><br><br>
        <button type="submit">Save Page</button>
    </form>
    </cfoutput>
</body>
</html>