<!DOCTYPE html>
<html>
<head>
    <title>Task 13 - Keyword Highlight</title>
    <style>
        .highlight {
            background-color: yellow;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <h2>Keyword Search</h2>

    <cfset textContent = "the quick brown fox jumps over the lazy dog">

    <form action="index.cfm" method="post">
        Enter Keyword: <input type="text" name="keyword">
        <input type="submit" value="Submit">
    </form>
    <br>

    <cfif structKeyExists(form, "keyword") AND len(trim(form.keyword)) GT 0>
        <cfset searchWord = trim(form.keyword)>
        
        <cfset matchesArray = REMatchNoCase(searchWord, textContent)>
        <cfset totalFound = ArrayLen(matchesArray)>

        <cfset resultText = ReplaceNoCase(textContent, searchWord, "<span class='highlight'>" & searchWord & "</span>", "ALL")>

        <cfoutput>
            Found the key word in #totalFound# time(s) - #resultText#
        </cfoutput>
    </cfif>

</body>
</html>