<!DOCTYPE html>
<html>
<head>
    <title>Task 21 - Birthday Wishes</title>
    <style>
        body { font-family: sans-serif; }
        .form-group { margin-bottom: 15px; }
        label { display: block; font-weight: bold; margin-bottom: 5px; }
        .success { color: green; font-weight: bold; }
        .error { color: red; font-weight: bold; }
        textarea { width: 300px; height: 100px; }
        input[type="text"], input[type="email"] { width: 300px; }
    </style>
</head>
<body>
    <h2>Send Birthday Wishes</h2>

    <cfparam name="msg" default="">
    <cfparam name="msgClass" default="">

    <cfif structKeyExists(form, "submit")>
        <cftry>
            <cfset uploadDir = expandPath("./images/")>
            <cfif not directoryExists(uploadDir)>
                <cfdirectory action="create" directory="#uploadDir#">
            </cfif>

            <cffile action="upload" 
                    filefield="greetingImage" 
                    destination="#uploadDir#" 
                    nameConflict="makeUnique"
                    result="uploadResult">

            <cfset filePath = uploadResult.serverDirectory & "/" & uploadResult.serverFile>

            <cfmail to="#form.babyEmail#" 
                    from="noreply@birthdayapp.com" 
                    subject="Happy Birthday #form.babyName#!" 
                    type="html">
                
                <h3>Happy Birthday #form.babyName#!</h3>
                <p>Here are your wishes:</p>
                <blockquote>#form.wishes#</blockquote>
                
                <p>Please find your greeting card attached!</p>
                
                <cfmailparam file="#filePath#">
            </cfmail>

            <cfset msg = "Birthday wishes sent successfully to " & form.babyEmail & "!">
            <cfset msgClass = "success">
            
        <cfcatch type="any">
            <cfset msg = "Error: " & cfcatch.message>
            <cfif findNoCase("mail", cfcatch.message) OR findNoCase("connection", cfcatch.message)>
                <cfset msg = msg & " <br>(Hint: Check your ColdFusion Administrator Mail Settings)">
            </cfif>
            <cfset msgClass = "error">
        </cfcatch>
        </cftry>
    </cfif>

    <cfif len(msg)>
        <p class="#msgClass#"><cfoutput>#msg#</cfoutput></p>
    </cfif>

    <form action="index.cfm" method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label for="babyName">Birthday Baby Name:</label>
            <input type="text" name="babyName" id="babyName" required>
        </div>
        
        <div class="form-group">
            <label for="babyEmail">His Email Id:</label>
            <input type="email" name="babyEmail" id="babyEmail" required>
        </div>
        
        <div class="form-group">
            <label for="wishes">Birthday Wishes:</label>
            <textarea name="wishes" id="wishes" required></textarea>
        </div>
        
        <div class="form-group">
            <label for="greetingImage">Greeting Image:</label>
            <input type="file" name="greetingImage" id="greetingImage" accept="image/*" required>
        </div>
        
        <input type="submit" name="submit" value="Send Wishes">
    </form>

</body>
</html>