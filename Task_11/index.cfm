<!DOCTYPE html>
<html>
<head>
    <title>Task 11: Multiply Function</title>
</head>
<body>
    <h2>Multiply Function Variable Arguments</h2>

    <cffunction name="multiply" access="public" returntype="numeric" output="false">
        <cfset var result = 1>

        <cfloop from="1" to="#ArrayLen(arguments)#" index="i">
            <cfset result = result * arguments[i]>
        </cfloop>

        <cfreturn result>
    </cffunction>

    <h3>Test 1: multiply(1, 2)</h3>
    <cfset res = multiply(1, 2)>
    <cfdump var="#res#">
    <br><br>

    <h3>Test 2: multiply(1, 2, 3)</h3>
    <cfset res = multiply(1, 2, 3)>
    <cfdump var="#res#">
    <br><br>

    <h3>Test 3: multiply(1, 2, 3, 4)</h3>
    <cfset res = multiply(1, 2, 3, 4)>
    <cfdump var="#res#">
    <br><br>

</body>
</html>