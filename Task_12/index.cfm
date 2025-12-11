<!DOCTYPE html>
<html>
<head>
    <title>Task 12: SQL Interaction</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <h2>Task 12: Nth Row Retrieval</h2>

    <form method="post">
        <label for="rowNum">Enter a number (n &lt; 10): </label>
        <input type="number" name="rowNum" id="rowNum" required>
        <input type="submit" value="Submit">
    </form>

    <cfif structKeyExists(form, "rowNum") AND isNumeric(form.rowNum)>
        <cfset getAllEmployees = application.objEmployeeService.getAllEmployees()>
        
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
        
        <cfif n LT 10 AND n GT 0 AND getAllEmployees.recordCount GTE n>
            <div class="result">
                <strong>Result for Row #n#:</strong><br>
                First Name: <cfoutput>#getAllEmployees.FirstName[n]#</cfoutput><br>
                Last Name: <cfoutput>#getAllEmployees.LastName[n]#</cfoutput>
            </div>
        <cfelse>
            <div class="error">
                Please enter a number between 1 and <cfoutput>#getAllEmployees.recordCount#</cfoutput> (or 9 if less data).
            </div>
        </cfif>
    </cfif>

</body>
</html>