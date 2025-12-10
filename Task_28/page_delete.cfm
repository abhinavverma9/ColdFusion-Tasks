<cfif NOT structKeyExists(session, "role") OR (session.role NEQ "admin" AND session.role NEQ "editor")>
    <cflocation url="login.cfm" addtoken="false">
</cfif>

<cfif structKeyExists(url, "id") AND isNumeric(url.id)>
    <cfquery>
        DELETE FROM "page"
        WHERE pageid = <cfqueryparam value="#url.id#" cfsqltype="cf_sql_integer">
    </cfquery>
</cfif>

<cflocation url="admin.cfm" addtoken="false">