<cfset auth = new Auth()>
<cfset auth.logout()>
<cflocation url="index.cfm" addtoken="false">