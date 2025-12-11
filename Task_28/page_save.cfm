<cfset auth = new Auth()>
<cfif NOT auth.hasRole(["admin","editor"])>
    <cflocation url="login.cfm" addtoken="false">
</cfif>

<cfset pageService = new PageService()>

<cfparam name="form.pageid" default="0">
<cfparam name="form.pagename" default="">
<cfparam name="form.pagedescs" default="">

<cfset pageService.savePage(
    pagename = form.pagename,
    pagedescs = form.pagedescs,
    pageid = form.pageid
)>

<cflocation url="admin.cfm" addtoken="false">