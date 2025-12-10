<!DOCTYPE html>
<html>
<head>
    <title>Task 7: Persistent Structure</title>
    <style>
        body { font-family: sans-serif; line-height: 1.6; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input[type="text"] { padding: 8px; width: 300px; }
        button { padding: 10px 15px; background-color: #17a2b8; color: white; border: none; cursor: pointer; }
        button:hover { background-color: #138496; }
        .result { margin-top: 20px; padding: 15px; background-color: #d1ecf1; border-radius: 5px; }
        .reset-btn { background-color: #dc3545; margin-left: 10px; text-decoration: none; padding: 10px 15px; color: white; display: inline-block; font-size: 13.33px; border-radius: 2px; }
        .reset-btn:hover { background-color: #c82333; }
    </style>
</head>
<body>

    <h2>ColdFusion Persistent Structure (Session)</h2>

    <cfif NOT structKeyExists(session, "myStruct")>
        <cfset session.myStruct = structNew()>
    </cfif>

    <cfif structKeyExists(form, "submit")>
        <cfif len(trim(form.textBox1)) AND len(trim(form.textBox2))>
            <cfset session.myStruct[trim(form.textBox1)] = trim(form.textBox2)>
        </cfif>
    </cfif>
    
    <form method="post" action="index.cfm">
        <div class="form-group">
            <label for="textBox1">Key:</label>
            <input type="text" id="textBox1" name="textBox1" required>
        </div>
        <div class="form-group">
            <label for="textBox2">Value:</label>
            <input type="text" id="textBox2" name="textBox2" required>
        </div>
        <button type="submit" name="submit">Add to Structure</button>
    </form>

    <div class="result">
        <h3>Current Session Structure Dump:</h3>
        <cfdump var="#session.myStruct#" label="Session Data">
    </div>

</body>
</html>