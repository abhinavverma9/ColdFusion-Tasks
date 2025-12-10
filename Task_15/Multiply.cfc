<cfcomponent displayname="Multiply">

    <cffunction name="multiply" access="public" returntype="numeric" output="false">
        <cfset var result = 1>
        
        <cfloop collection="#arguments#" item="key">
             <cfset result = result * arguments[key]>
        </cfloop>

        <cfreturn result>
    </cffunction>

</cfcomponent>