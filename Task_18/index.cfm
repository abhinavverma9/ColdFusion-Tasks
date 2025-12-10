<!DOCTYPE html>
<html>
<head>
    <title>Task 18 - Manual Query</title>
</head>
<body>
    <h2>Task 18: Creating a Query Manually</h2>

    <cfset myQuery = QueryNew("ID,Name,Email", "Integer,VarChar,VarChar")>

    <cfset QueryAddRow(myQuery)>
    <cfset QuerySetCell(myQuery, "ID", 1)>
    <cfset QuerySetCell(myQuery, "Name", "John Doe")>
    <cfset QuerySetCell(myQuery, "Email", "john@example.com")>

    <cfset QueryAddRow(myQuery)>
    <cfset QuerySetCell(myQuery, "ID", 2)>
    <cfset QuerySetCell(myQuery, "Name", "Jane Smith")>
    <cfset QuerySetCell(myQuery, "Email", "jane@example.com")>

    <cfset QueryAddRow(myQuery)>
    <cfset QuerySetCell(myQuery, "ID", 3)>
    <cfset QuerySetCell(myQuery, "Name", "Bob Johnson")>
    <cfset QuerySetCell(myQuery, "Email", "bob@example.com")>

    <h3>Query Result:</h3>
    <cfdump var="#myQuery#" label="Manual Query Data">
    
    <br><br>
    
    <h3>Looping through the Query:</h3>
    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
        </tr>
        <cfoutput query="myQuery">
        <tr>
            <td>#ID#</td>
            <td>#Name#</td>
            <td>#Email#</td>
        </tr>
        </cfoutput>
    </table>

</body>
</html>