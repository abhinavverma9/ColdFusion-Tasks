<!DOCTYPE html>
<html>
<head>
    <title>Initialize Database</title>
    <style>
        body { font-family: sans-serif; padding: 20px; }
        .success { color: green; background: #e6fffa; padding: 10px; border: 1px solid #b2f5ea; }
        .error { color: red; background: #fff5f5; padding: 10px; border: 1px solid #feb2b2; }
    </style>
</head>
<body>
    <h2>Database Initialization</h2>

    <cftry>
        <cfset createObject("java", "org.sqlite.JDBC")>
        <div class="success">SUCCESS: SQLite Driver found!</div>
    <cfcatch>
        <div class="error">
            <strong>ERROR: SQLite JDBC Driver NOT found.</strong><br>
            Please download <code>sqlite-jdbc-....jar</code> and place it in the <code>Task_12/lib</code> folder.<br>
            Then reload this page.<br>
            <a href="https://github.com/xerial/sqlite-jdbc/releases" target="_blank">Download JAR here</a>
        </div>
        <cfabort>
    </cfcatch>
    </cftry>

    <cftry>
        <cffile action="read" file="#expandPath('./setup.sql')#" variable="sqlScript">

        <cfloop list="#sqlScript#" index="statement" delimiters=";">
            <cfset cleanStmt = trim(statement)>
            <cfif len(cleanStmt)>
                <cfquery datasource="cf_tasks">
                    #preserveSingleQuotes(cleanStmt)#
                </cfquery>
                <p>Executed: <cfoutput>#left(cleanStmt, 50)#...</cfoutput></p>
            </cfif>
        </cfloop>

        <div class="success">
            <strong>SUCCESS!</strong> Database table created and populated.<br>
            <a href="index.cfm">Go to Task 12 App</a>
        </div>

    <cfcatch>
        <div class="error">
            <strong>Error running SQL:</strong> <cfoutput>#cfcatch.message#</cfoutput><br>
            <cfoutput>#cfcatch.detail#</cfoutput>
        </div>
    </cfcatch>
    </cftry>

</body>
</html>