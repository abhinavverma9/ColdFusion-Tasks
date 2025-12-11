<cfset auth = new Auth()>
<cfset loginResult = auth.login(form.username, form.pwd)>

<cfif loginResult.success>
    <cfset userRole = loginResult.user.role>
    <cfif userRole EQ "admin" OR userRole EQ "editor">
        <cflocation url="admin.cfm" addtoken="false">
    <cfelse>
        <cflocation url="index.cfm" addtoken="false">
    </cfif>
<cfelse>
    <cflocation url="login.cfm?error=1" addtoken="false">
</cfif>