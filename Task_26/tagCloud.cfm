<!DOCTYPE html>
<html>
<head>
    <title>Task 26: Tag Cloud</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        .container { max-width: 800px; margin: 0 auto; }
        .list-view { margin-top: 20px; }
        .tag-cloud { 
            margin-top: 40px; 
            padding: 20px; 
            border: 1px solid #ddd; 
            background-color: #f9f9f9; 
            text-align: center;
            line-height: 1.8;
        }
        .tag { margin: 5px; display: inline-block; }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Word Statistics & Tag Cloud</h1>
        <p><a href="index.cfm">&larr; Back to Input</a></p>

        <cfquery name="wordStats">
            SELECT word, COUNT(*) as wordCount
            FROM tags
            WHERE LENGTH(word) >= 3
            GROUP BY word
            ORDER BY wordCount DESC, LENGTH(word) DESC, word ASC
        </cfquery>

        <h2>Word List (Task 2)</h2>
        <div class="list-view">
            <table>
                <thead>
                    <tr>
                        <th>Word</th>
                        <th>Count</th>
                    </tr>
                </thead>
                <tbody>
                    <cfoutput query="wordStats">
                        <tr>
                            <td>#word#</td>
                            <td>#wordCount#</td>
                        </tr>
                    </cfoutput>
                    <cfif wordStats.recordCount eq 0>
                        <tr><td colspan="2">No words found. Go back and add some text!</td></tr>
                    </cfif>
                </tbody>
            </table>
        </div>

        <h2>Tag Cloud (Task 3)</h2>
        <div class="tag-cloud">
            <cfif wordStats.recordCount gt 0>
                <cfset maxCount = wordStats.wordCount[1]> 

                <cfset minCount = wordStats.wordCount[wordStats.recordCount]>
                
                <cfset minFontSize = 14>
                <cfset maxFontSize = 50>
                
                <cfoutput query="wordStats">
                    <cfif maxCount eq minCount>
                        <cfset fontSize = minFontSize>
                    <cfelse>
                        <cfset fontSize = minFontSize + ((wordCount - minCount) / (maxCount - minCount)) * (maxFontSize - minFontSize)>
                    </cfif>
                    
                    <!--- Random Color --->
                    <cfset r = randRange(0, 200)>
                    <cfset g = randRange(0, 200)>
                    <cfset b = randRange(0, 200)>
                    
                    <span class="tag" style="font-size: #fontSize#px; color: rgb(#r#,#g#,#b#);">
                        #word#
                    </span>
                </cfoutput>
            <cfelse>
                <p>No tags to display.</p>
            </cfif>
        </div>
    </div>
</body>
</html>