<!DOCTYPE html>
<html>
<head>
    <title>Task 19 - Visits Counter</title>
</head>
<body>
    <h2>Task 19: Visits Counter</h2>


    <cfparam name="cookie.VisitsCounter" default="0">

    <cfif structKeyExists(form, "submitButton")>
        <cfset currentVisits = val(cookie.VisitsCounter) + 1>
        
        <cfcookie name="VisitsCounter" value="#currentVisits#" expires="1">
    </cfif>

    <cfoutput>
        <p>Visits Counter: <strong>#cookie.VisitsCounter#</strong></p>
    </cfoutput>

    <form action="index.cfm" method="post">
        <input type="submit" name="submitButton" value="Increase Count">
    </form>

</body>
</html>