<!DOCTYPE html>
<html>
<head>
    <title>Task 6: Structure Creator</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <h2>ColdFusion Structure Creator</h2>

    <form method="post" action="index.cfm">
        <div class="form-group">
            <label for="textBox1">Key:</label>
            <input type="text" id="textBox1" name="textBox1" required>
        </div>
        <div class="form-group">
            <label for="textBox2">Value:</label>
            <input type="text" id="textBox2" name="textBox2" required>
        </div>
        <button type="submit" name="submit">Create Structure and Dump</button>
    </form>

    <cfif structKeyExists(form, "submit")>
        <cfset myStruct = structNew()>
        <cfset structInsert(myStruct, form.textBox1, form.textBox2)>

        <div class="result">
            <h3>Dump of Created Structure:</h3>
            <cfdump var="#myStruct#">
        </div>
    </cfif>

</body>
</html>