<!DOCTYPE html>
<html>
<head>
    <title>Task 25: Text to Database</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        .container { max-width: 600px; margin: 0 auto; }
        textarea { width: 100%; height: 150px; margin-bottom: 10px; }
        button { padding: 10px 20px; background-color: #28a745; color: white; border: none; cursor: pointer; }
        button:hover { background-color: #218838; }
        .message { color: green; margin-bottom: 15px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Task 25: Store Words</h1>
        
        <cfif structKeyExists(form, "submitText")>
            <!--- Process the form --->
            <cfset tagProcessor = new tagCloud()>
            <cfset processedData = tagProcessor.processText(form.userText)>
            
            <cftransaction>
                <cfloop array="#processedData.words#" index="word">
                    <cfquery>
                        INSERT INTO tags (word) VALUES (<cfqueryparam value="#word#" cfsqltype="cf_sql_varchar">)
                    </cfquery>
                </cfloop>
            </cftransaction>
            
            <div class="message">
                Success! Processed <cfoutput>#arrayLen(processedData.words)#</cfoutput> words.
            </div>
        </cfif>

        <form method="post" action="index.cfm">
            <label for="userText">Enter your text (paragraph):</label><br>
            <textarea name="userText" id="userText" required></textarea><br>
            <button type="submit" name="submitText">Submit to Database</button>
        </form>
        
        <p>
            <a href="tagCloud.cfm">View Tag Cloud & Results</a>
        </p>
    </div>
</body>
</html>