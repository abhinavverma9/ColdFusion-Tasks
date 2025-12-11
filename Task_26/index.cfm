<!DOCTYPE html>
<html>
<head>
    <title>Task 26: File to Database</title>
    <link rel="stylesheet" href="css/style.css">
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
                
                <cfset processedData = application.objTagCloud.processText(fileContent)>
                
                <cfif arrayLen(processedData.words) GT 0>
                    <cfset application.objTagCloud.saveWords(processedData.words)>
                    <div class="message">
                        Success! Processed file and added <cfoutput>#arrayLen(processedData.words)#</cfoutput> words.
                    </div>
                <cfelse>
                    <div class="message">
                        No words found to process or save from the uploaded file.
                    </div>
                </cfif>
            <cfcatch type="any">
                 <div class="error">
                    <h3>Error Occurred</h3>
                    <p><strong>Message:</strong> <cfoutput>#cfcatch.message#</cfoutput></p>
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