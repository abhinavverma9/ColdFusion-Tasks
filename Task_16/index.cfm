<!DOCTYPE html>
<html>
<head>
    <title>Task 16 - 3x3 Grid Data</title>
    <style>
        pre {
            font-family: monospace;
            white-space: pre-wrap;
        }
    </style>
</head>
<body>
    <h2>Task 16: 3x3 Grid Data</h2>

    <cfoutput>
    <cfloop from="1" to="3" index="row">
        <cfloop from="1" to="3" index="col">
            <cfset value = row + (col - 1) * 3>
            #value#&nbsp;&nbsp;&nbsp;&nbsp;
        </cfloop>
        <br>
    </cfloop>
    </cfoutput>

    <p>This program generates a 3x3 grid of numbers with column-wise filling.</p>

</body>
</html>