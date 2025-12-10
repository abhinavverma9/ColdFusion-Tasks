<!DOCTYPE html>
<html>
<head>
    <title>Image Details</title>
</head>
<body>
    <h2>Image Details</h2>
    
    <cfparam name="url.id" default="">
    
    <cfset imageData = "">
    
    <cfloop array="#application.uploadedImages#" index="img">
        <cfif img.id eq url.id>
            <cfset imageData = img>
            <cfbreak>
        </cfif>
    </cfloop>
    
    <cfif isStruct(imageData)>
        <cfoutput>
            <p><strong>Image Name:</strong> #imageData.name#</p>
            <p><strong>Description:</strong> #imageData.description#</p>
            <br>
            <img src="assets/#imageData.filename#" alt="#imageData.name#" style="max-width: 500px;">
            <br><br>
            <a href="index.cfm">Back to List</a>
        </cfoutput>
    <cfelse>
        <p>Image not found.</p>
        <a href="index.cfm">Back to List</a>
    </cfif>
</body>
</html>