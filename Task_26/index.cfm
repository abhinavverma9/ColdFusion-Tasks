<!DOCTYPE html>
<html>
<head>
    <title>Task 26: File to Database</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        .container { max-width: 600px; margin: 0 auto; }
        input[type="file"] { margin-bottom: 20px; display: block; }
        button { padding: 10px 20px; background-color: #007bff; color: white; border: none; cursor: pointer; }
        button:hover { background-color: #0056b3; }
        .message { color: green; margin-bottom: 15px; }
        .error { color: red; margin-bottom: 15px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Task 26: Upload Text File</h1>
        
        <cfif structKeyExists(form, "submitFile")>
            
            <cftry>
                <cffile action="upload"
                        fileField="userFile"
                        destination="#expandPath('.')#"
                        nameConflict="makeUnique"
                        accept="text/plain">
                
                <cfset uploadedFilePath = cffile.serverDirectory & "\" & cffile.serverFile>
                
                <cffile action="read" file="#uploadedFilePath#" variable="fileContent" charset="utf-8">
                
                <cffile action="delete" file="#uploadedFilePath#">
                
                <cfset tagProcessor = new tagCloud()>
                <cfset processedData = tagProcessor.processText(fileContent)>
                
                <cftransaction>
                    <cfloop array="#processedData.words#" index="word">
                        <cftry>
                            <cfquery datasource="cf_task26">
                                INSERT INTO tags (word) VALUES (<cfqueryparam value="#word#" cfsqltype="cf_sql_varchar">)
                            </cfquery>
                        <cfcatch type="any">
                            <cfthrow message="Error inserting word '#word#': #cfcatch.message#" detail="#cfcatch.detail#">
                        </cfcatch>
                        </cftry>
                    </cfloop>
                </cftransaction>
                
                <div class="message">
                    Success! Processed file and added <cfoutput>#arrayLen(processedData.words)#</cfoutput> words.
                </div>
                
            <cfcatch type="any">
                 <div class="error">
                    <h3>Error Occurred</h3>
                    <p><strong>Message:</strong> <cfoutput>#cfcatch.message#</cfoutput></p>
                    <p><strong>Detail:</strong> <cfoutput>#cfcatch.detail#</cfoutput></p>
                    <cfif structKeyExists(cfcatch, "sql")>
                        <p><strong>SQL:</strong> <cfoutput>#cfcatch.sql#</cfoutput></p>
                    </cfif>
                </div>
            </cfcatch>
            </cftry>
            
        </cfif>

        <form method="post" action="index.cfm" enctype="multipart/form-data">
            <label for="userFile">Select a text file (.txt):</label><br>
            <input type="file" name="userFile" id="userFile" required accept=".txt"><br>
            <button type="submit" name="submitFile">Upload & Process</button>
        </form>
        
        <p>
            <a href="tagCloud.cfm">View Tag Cloud & Results</a>
        </p>
    </div>
</body>
</html>