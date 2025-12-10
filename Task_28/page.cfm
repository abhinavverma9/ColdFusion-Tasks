<!DOCTYPE html>
<html>
<head>
    <title>View Page</title>
</head>
<body>
    <cfparam name="url.id" default="0">

    <cfif isNumeric(url.id) AND url.id GT 0>
        <cfquery name="qryPage">
            SELECT pagename, pagedescs
            FROM "page"
            WHERE pageid = <cfqueryparam value="#url.id#" cfsqltype="cf_sql_integer">
        </cfquery>

        <cfif qryPage.recordCount EQ 1>
            <h1><cfoutput>#qryPage.pagename#</cfoutput></h1>
            <div><cfoutput>#qryPage.pagedescs#</cfoutput></div>
        <cfelse>
            <h1>Page Not Found</h1>
            <p>The requested page does not exist.</p>
        </cfif>
    <cfelse>
        <h1>Invalid Page ID</h1>
        <p>Please provide a valid page ID.</p>
    </cfif>

    <p><a href="index.cfm">Back to Home</a></p>
</body>
</html>