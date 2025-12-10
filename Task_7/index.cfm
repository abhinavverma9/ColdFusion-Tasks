<!DOCTYPE html>
<html>
<head>
    <title>Task 7: Persistent Structure</title>
    <link rel="stylesheet" href="css/style.css">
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