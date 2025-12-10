<!DOCTYPE html>
<html>
<head>
    <title>Task 10: Structure with Duplicate Check</title>
    <style>
        body { font-family: sans-serif; line-height: 1.6; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input[type="text"] { padding: 8px; width: 300px; }
        button { padding: 10px 15px; background-color: #007bff; color: white; border: none; cursor: pointer; }
        button:hover { background-color: #0056b3; }
        .error { color: #721c24; background-color: #f8d7da; border: 1px solid #f5c6cb; padding: 10px; border-radius: 5px; margin-bottom: 15px; }
        .result { margin-top: 20px; padding: 15px; background-color: #f8f9fa; border-radius: 5px; }
    </style>
</head>
<body>

    <h2>Structure Key-Value Store (No Duplicates)</h2>

    <cfif NOT structKeyExists(session, "myStruct")>
        <cfset session.myStruct = structNew()>
    </cfif>
    
    <cfparam name="errorMessage" default="">

    <cfif structKeyExists(form, "submit")>
        <cfset newKey = trim(form.textBox1)>
        <cfset newValue = trim(form.textBox2)>

        <cfif len(newKey) AND len(newValue)>
            <cfif structKeyExists(session.myStruct, newKey)>
                <cfset errorMessage = "'" & newKey & "' already present. Cannot add again">
            <cfelse>
                <cfset session.myStruct[newKey] = newValue>
            </cfif>
        </cfif>
    </cfif>

    <cfif len(errorMessage)>
        <div class="error"><cfoutput>#errorMessage#</cfoutput></div>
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
        <button type="submit" name="submit">Submit</button>
    </form>

    <div class="result">
        <h3>Structure Dump (Sorted):</h3>
        <cfset keyArray = StructKeyArray(session.myStruct)>

        <cfset ArraySort(keyArray, "textnocase")>
        
        <cfset sortedStruct = StructNew("ordered")>
        
        <cfloop array="#keyArray#" index="key">
            <cfset sortedStruct[key] = session.myStruct[key]>
        </cfloop>
        
        <cfdump var="#sortedStruct#">
    </div>

</body>
</html>