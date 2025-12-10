<cfquery name="qryUser">
    SELECT userid, username, role
    FROM "user"
    WHERE username = <cfqueryparam value="#form.username#" cfsqltype="cf_sql_varchar">
    AND pwd = <cfqueryparam value="#form.pwd#" cfsqltype="cf_sql_varchar">
</cfquery>

<cfif qryUser.recordCount EQ 1>
    <cfset session.userid = qryUser.userid>
    <cfset session.username = qryUser.username>
    <cfset session.role = qryUser.role>

    <cfif session.role EQ "admin" OR session.role EQ "editor">
        <cflocation url="admin.cfm" addtoken="false">
    <cfelse>
        <cflocation url="index.cfm" addtoken="false">
    </cfif>
<cfelse>
    <cflocation url="login.cfm?error=1" addtoken="false">
</cfif>