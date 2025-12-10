<!DOCTYPE html>
<html>
<head>
    <title>Task 22 - JSON to Table</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <h2>JSON Data in Table Format</h2>

    <cfset jsonString = '[{"Name":"saravanan","Age":27,"LOCATION":"dubai"},{"Name":"Ram","Age":26,"LOCATION":"Kovilpatti"}]'>

    <cfset dataArray = deserializeJSON(jsonString)>

    <table>
        <thead>
            <tr>
                <th>Name</th>
                <th>Age</th>
                <th>Location</th>
            </tr>
        </thead>
        <tbody>
            <cfoutput>
                <cfloop array="#dataArray#" index="row">
                    <tr>
                        <td>#row.Name#</td>
                        <td>#row.Age#</td>
                        <td>#row.LOCATION#</td>
                    </tr>
                </cfloop>
            </cfoutput>
        </tbody>
    </table>
</body>
</html>