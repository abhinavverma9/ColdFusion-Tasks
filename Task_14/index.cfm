<!DOCTYPE html>
<html>
<head>
    <title>Task 14 - Image Upload</title>
    <style>
        body { font-family: sans-serif; }
        .error { color: red; }
        .success { color: green; }
        .form-group { margin-bottom: 10px; }
        label { display: inline-block; width: 100px; vertical-align: top;}
        .image-list { margin-top: 20px; }
        .image-item { margin-bottom: 10px; padding: 5px; border-bottom: 1px solid #ccc; }
    </style>
</head>
<body>

    <h2>Image Upload Task</h2>

    <cfparam name="message" default="">
    <cfparam name="messageType" default="">

    <cfif structKeyExists(form, "submit")>
        <cftry>
            <cfif len(trim(form.imageFile))>
                <cffile action="upload" 
                        filefield="imageFile" 
                        destination="#expandPath('./assets/')#" 
                        nameConflict="makeUnique"
                        result="uploadResult">

                <cfset allowedExtensions = "jpg,jpeg,png,gif">
                <cfif not listFindNoCase(allowedExtensions, uploadResult.serverFileExt)>
                    <cffile action="delete" file="#uploadResult.serverDirectory#/#uploadResult.serverFile#">
                    <cfset message = "Invalid file type. Only JPG, PNG, and GIF are allowed.">
                    <cfset messageType = "error">
                <cfelseif uploadResult.fileSize gt 1048576>
                    <cffile action="delete" file="#uploadResult.serverDirectory#/#uploadResult.serverFile#">
                    <cfset message = "File size too large. Max 1 MB allowed.">
                    <cfset messageType = "error">
                <cfelse>

                    <cfset thumbFileName = "thumb_" & uploadResult.serverFile>
                    <cfimage action="resize" 
                             source="#uploadResult.serverDirectory#/#uploadResult.serverFile#" 
                             destination="#uploadResult.serverDirectory#/#thumbFileName#" 
                             width="20" 
                             height="20" 
                             overwrite="true">

                    <cfset newImage = {
                        id = CreateUUID(),
                        name = trim(form.imageName),
                        description = trim(form.description),
                        filename = uploadResult.serverFile,
                        thumbname = thumbFileName
                    }>
                    
                    <cfset arrayAppend(application.uploadedImages, newImage)>
                    
                    <cfset message = "Image uploaded successfully!">
                    <cfset messageType = "success">
                </cfif>
            <cfelse>
                <cfset message = "Please select a file.">
                <cfset messageType = "error">
            </cfif>
            <cfcatch type="any">
                <cfset message = "Error: " & cfcatch.message>
                <cfset messageType = "error">
            </cfcatch>
        </cftry>
    </cfif>

    <cfif len(message)>
        <p class="#messageType#"><cfoutput>#message#</cfoutput></p>
    </cfif>

    <form action="index.cfm" method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label for="imageName">Image Name:</label>
            <input type="text" name="imageName" id="imageName" required>
        </div>
        <div class="form-group">
            <label for="description">Description:</label>
            <textarea name="description" id="description" required></textarea>
        </div>
        <div class="form-group">
            <label for="imageFile">Upload Image:</label>
            <input type="file" name="imageFile" id="imageFile" accept=".jpg,.jpeg,.png,.gif" required>
            <small>(Max 1MB, JPG/PNG/GIF)</small>
        </div>
        <input type="submit" name="submit" value="Upload">
    </form>

    <hr>

    <h3>Uploaded Images</h3>
    <div class="image-list">
        <cfif arrayLen(application.uploadedImages)>
            <cfloop array="#application.uploadedImages#" index="img">
                <div class="image-item">
                    <cfoutput>
                        <img src="assets/#img.thumbname#" alt="Thumbnail">
                        <a href="details.cfm?id=#img.id#">#img.name#</a>
                    </cfoutput>
                </div>
            </cfloop>
        <cfelse>
            <p>No images uploaded yet.</p>
        </cfif>
    </div>

</body>
</html>