<!DOCTYPE html>
<html>
<head>
    <title>Task 22 - JSON to Table</title>
    <style>
        body { font-family: sans-serif; }
        table { border-collapse: collapse; width: 50%; margin-top: 20px; }
        th, td { border: 1px solid #dddddd; text-align: left; padding: 8px; }
        th { background-color: #f2f2f2; }
    </style>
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