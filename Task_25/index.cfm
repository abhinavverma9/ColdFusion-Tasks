<!DOCTYPE html>
<html>
<head>
    <title>Task 25: Text to Database</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>Task 25: Store Words</h1>
        
        <cfif structKeyExists(form, "submitText")>
            <!--- Process the form --->
            <cfset processedData = application.objTagCloud.processText(form.userText)>
            
            <cfif arrayLen(processedData.words) GT 0>
                <cfset application.objTagCloud.saveWords(processedData.words)>
                <div class="message">
                    Success! Processed <cfoutput>#arrayLen(processedData.words)#</cfoutput> words.
                </div>
            <cfelse>
                <div class="message">
                    No words found to process or save.
                </div>
            </cfif>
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