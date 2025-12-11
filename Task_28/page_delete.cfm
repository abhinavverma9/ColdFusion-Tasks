<cfset auth = new Auth()>
<cfif NOT auth.hasRole(["admin","editor"])>
    <cflocation url="login.cfm" addtoken="false">
</cfif>

<cfset pageService = new PageService()>

<cfif structKeyExists(url, "id") AND isNumeric(url.id)>
    <cfset pageService.deletePage(url.id)>
</cfif>

<cflocation url="admin.cfm" addtoken="false">