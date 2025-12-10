<!DOCTYPE html>
<html>
<head>
    <title>Task 6: Structure Creator</title>
    <style>
        body { font-family: sans-serif; line-height: 1.6; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input[type="text"] { padding: 8px; width: 300px; }
        button { padding: 10px 15px; background-color: #28a745; color: white; border: none; cursor: pointer; }
        button:hover { background-color: #218838; }
        .result { margin-top: 20px; padding: 15px; background-color: #e2f0cb; border-radius: 5px; }
    </style>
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