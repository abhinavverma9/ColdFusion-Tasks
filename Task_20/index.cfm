<!DOCTYPE html>
<html>
<head>
    <title>Task 20 - Captcha & Email Validation</title>
    <style>
        .error { color: red; }
        .success { color: green; font-weight: bold; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
    </style>
</head>
<body>
    <h2>Subscribe to Newsletter</h2>

    <cfparam name="form.email" default="">
    <cfparam name="form.captcha" default="">
    <cfparam name="message" default="">
    <cfparam name="messageClass" default="">

    <cfif structKeyExists(form, "submit")>
        
        <cfif NOT isValid("email", form.email)>
            <cfset message = "Please enter a valid email address.">
            <cfset messageClass = "error">
        
        <cfelseif NOT structKeyExists(session, "captchaText") OR compareNoCase(form.captcha, session.captchaText) NEQ 0>
            <cfset message = "Incorrect captcha text. Please try again.">
            <cfset messageClass = "error">
        
        <cfelse>
            <cfset message = "Email Address successfully subscribe our newsletter">
            <cfset messageClass = "success">
        </cfif>

    </cfif>

    <cfset chars = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789">
    <cfset newCaptcha = "">
    <cfloop from="1" to="6" index="i">
        <cfset r = randRange(1, len(chars))>
        <cfset newCaptcha = newCaptcha & mid(chars, r, 1)>
    </cfloop>

    <cfset session.captchaText = newCaptcha>

    <cfif len(message)>
        <p class="#messageClass#"><cfoutput>#message#</cfoutput></p>
    </cfif>

    <form action="index.cfm" method="post">
        <div class="form-group">
            <label for="email">Email Address:</label>
            <input type="text" name="email" id="email" value="<cfoutput>#form.email#</cfoutput>">
        </div>

        <div class="form-group">
            <label>Captcha:</label>
            <cfimage action="captcha" text="#session.captchaText#" width="200" height="50" difficulty="medium">
            <br>
            <label for="captcha">Enter the text above:</label>
            <input type="text" name="captcha" id="captcha" autocomplete="off">
        </div>

        <input type="submit" name="submit" value="Subscribe">
    </form>

</body>
</html>