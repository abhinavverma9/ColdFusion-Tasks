<!DOCTYPE html>
<html>
<head>
    <title>Initialize Database</title>
    <link rel="stylesheet" href="css/init_style.css">
</head>
<body>
    <h2>Database Initialization</h2>

    <cftry>
        <cfset result = application.objEmployeeService.executeSqlScript(expandPath('./setup.sql'))>
        <cfif result.success>
            <div class="success">
                <strong>SUCCESS!</strong> #result.message#<br>
                Database table created and populated.
                <a href="index.cfm">Go to Task 12 App</a>
            </div>
        <cfelse>
            <div class="error">
                <strong>Error running SQL:</strong> #result.message#
            </div>
        </cfif>
    <cfcatch type="any">
        <div class="error">
            <strong>Unhandled Error during Initialization:</strong> <cfoutput>#cfcatch.message#</cfoutput><br>
            <cfoutput>#cfcatch.detail#</cfoutput>
        </div>
    </cfcatch>
    </cftry>
</body>
</html>