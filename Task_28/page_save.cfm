<cfif NOT structKeyExists(session, "role") OR (session.role NEQ "admin" AND session.role NEQ "editor")>
    <cflocation url="login.cfm" addtoken="false">
</cfif>

<cfparam name="form.pageid" default="0">
<cfparam name="form.pagename" default="">
<cfparam name="form.pagedescs" default="">

<cfif form.pageid EQ 0>
    <cfquery>
        INSERT INTO "page" (pagename, pagedescs)
        VALUES (
            <cfqueryparam value="#form.pagename#" cfsqltype="cf_sql_varchar">,
            <cfqueryparam value="#form.pagedescs#" cfsqltype="cf_sql_longvarchar">
        )
    </cfquery>
<cfelse>
    <cfquery>
        UPDATE "page"
        SET
            pagename = <cfqueryparam value="#form.pagename#" cfsqltype="cf_sql_varchar">,
            pagedescs = <cfqueryparam value="#form.pagedescs#" cfsqltype="cf_sql_longvarchar">
        WHERE pageid = <cfqueryparam value="#form.pageid#" cfsqltype="cf_sql_integer">
    </cfquery>
</cfif>

<cflocation url="admin.cfm" addtoken="false">