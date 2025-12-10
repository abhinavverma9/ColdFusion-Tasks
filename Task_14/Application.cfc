<cfcomponent>
    <cfset this.name = "Task14App">
    <cfset this.sessionManagement = true>

    <cffunction name="onApplicationStart" returnType="boolean">
        <cfset application.uploadedImages = []>
        <cfreturn true>
    </cffunction>
</cfcomponent>