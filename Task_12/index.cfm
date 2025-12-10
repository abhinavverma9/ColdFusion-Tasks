<!DOCTYPE html>
<html>
<head>
    <title>Task 12: SQL Interaction</title>
    <style>
        body { font-family: sans-serif; padding: 20px; }
        table { border-collapse: collapse; width: 100%; max-width: 600px; margin-bottom: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .result { margin-top: 20px; padding: 10px; background-color: #e9ecef; border-left: 5px solid #007bff; }
        .error { color: red; }
    </style>
</head>
<body>

    <h2>Task 12: Nth Row Retrieval</h2>

    <form method="post">
        <label for="rowNum">Enter a number (n &lt; 10): </label>
        <input type="number" name="rowNum" id="rowNum" required>
        <input type="submit" value="Submit">
    </form>

    <cfif structKeyExists(form, "rowNum") AND isNumeric(form.rowNum)>
        <cftry>
            <cfquery name="getAllEmployees">
                SELECT FirstName, LastName FROM EmployeeNames
            </cfquery>
            <cfcatch type="database">
                <div class="error">
                    <strong>Error:</strong> Could not query database. Please ensure the datasource "cf_tasks" exists and the table "EmployeeNames" is created.
                    <br>SQL Script provided in <code>setup.sql</code>.
                    <br>Details: #cfcatch.message#
                </div>
                <cfabort>
            </cfcatch>
        </cftry>

        <h3>Employee Data (Total: <cfoutput>#getAllEmployees.recordCount#</cfoutput>)</h3>
        <table>
            <thead>
                <tr>
                    <th>Row #</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                </tr>
            </thead>
            <tbody>
                <cfoutput query="getAllEmployees">
                    <tr>
                        <td>#currentRow#</td>
                        <td>#FirstName#</td>
                        <td>#LastName#</td>
                    </tr>
                </cfoutput>
            </tbody>
        </table>

        <cfset n = numberFormat(form.rowNum, "0")>
        
        <cfif n LT 10 AND n GT 0>
            <div class="result">
                <strong>Result for Row #n#:</strong><br>
                First Name: <cfoutput>#getAllEmployees.FirstName[n]#</cfoutput>
            </div>
        <cfelse>
            <div class="error">
                Please enter a number between 1 and 9 (less than 10).
            </div>
        </cfif>
    </cfif>

</body>
</html>