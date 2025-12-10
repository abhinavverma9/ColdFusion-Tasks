<!DOCTYPE html>
<html>
<head>
    <title>Task 5: Age Calculator</title>
    <style>
        body { font-family: sans-serif; line-height: 1.6; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input[type="date"] { padding: 8px; }
        button { padding: 10px 15px; background-color: #007bff; color: white; border: none; cursor: pointer; }
        button:hover { background-color: #0056b3; }
        .result { margin-top: 20px; padding: 15px; background-color: #f0f0f0; border-radius: 5px; }
    </style>
</head>
<body>

    <h2>Age & Birthday Calculator</h2>

    <form method="post">
        <div class="form-group">
            <label for="userDob">Your Date of Birth:</label>
            <input type="date" id="userDob" name="userDob" required>
        </div>
        <div class="form-group">
            <label for="motherDob">Mother's Date of Birth:</label>
            <input type="date" id="motherDob" name="motherDob" required>
        </div>
        <button type="submit" name="submit">Calculate</button>
    </form>

    <cfif structKeyExists(form, "submit")>
        <cfset userDob = parseDateTime(form.userDob)>
        <cfset motherDob = parseDateTime(form.motherDob)>
        <cfset today = now()>

        <cfset userAge = DateDiff("yyyy", userDob, today)>
        <cfif DateCompare(DateAdd("yyyy", userAge, userDob), today) eq 1>
            <cfset userAge = userAge - 1>
        </cfif>

        <cfset motherAgeAtDelivery = DateDiff("yyyy", motherDob, userDob)>
        <cfif DateCompare(DateAdd("yyyy", motherAgeAtDelivery, motherDob), userDob) eq 1>
            <cfset motherAgeAtDelivery = motherAgeAtDelivery - 1>
        </cfif>

        <cfset userNextBday = CreateDate(Year(today), Month(userDob), Day(userDob))>
        <cfif DateCompare(userNextBday, today) eq -1>
            <cfset userNextBday = DateAdd("yyyy", 1, userNextBday)>
        </cfif>
        <cfset daysToUserBday = DateDiff("d", today, userNextBday)>

        <cfset motherNextBday = CreateDate(Year(today), Month(motherDob), Day(motherDob))>
        <cfif DateCompare(motherNextBday, today) eq -1>
            <cfset motherNextBday = DateAdd("yyyy", 1, motherNextBday)>
        </cfif>
        <cfset daysToMotherBday = DateDiff("d", today, motherNextBday)>

        <div class="result">
            <h3>Results:</h3>
            <p><strong>Your Age:</strong> <cfoutput>#userAge#</cfoutput> years old.</p>
            <p><strong>Mother's Age when she delivered you:</strong> <cfoutput>#motherAgeAtDelivery#</cfoutput> years old.</p>
            <p><strong>Days remaining for your birthday:</strong> <cfoutput>#daysToUserBday#</cfoutput> days.</p>
            <p><strong>Days remaining for mother's birthday:</strong> <cfoutput>#daysToMotherBday#</cfoutput> days.</p>
        </div>
    </cfif>

</body>
</html>