<!DOCTYPE html>
<html>
<head>
    <title>Task 17 - Odd/Even Colors</title>
    <style>
        .blue { color: blue; }
        .green { color: green; }
        .number-list { font-size: 18px; margin-top: 10px; }
    </style>
    <script>
        function validateForm() {
            var inputField = document.getElementById("limitInput");
            var value = inputField.value.trim();
            
            if (value === "" || isNaN(value)) {
                alert("Please enter a valid numeric value.");
                inputField.focus();
                return false;
            }
            
            if (parseInt(value) < 1) {
                alert("Please enter a number greater than 0.");
                inputField.focus();
                return false;
            }

            return true;
        }
    </script>
</head>
<body>
    <h2>Task 17: Odd (Blue) & Even (Green)</h2>

    <form action="index.cfm" method="post" onsubmit="return validateForm()">
        <label for="limitInput">Enter a number:</label>
        <input type="text" name="limitInput" id="limitInput" required>
        <input type="submit" value="Submit">
    </form>

    <div class="number-list">
        <cfif structKeyExists(form, "limitInput") AND isNumeric(form.limitInput)>
            <cfset limit = int(form.limitInput)>
            
            <cfoutput>
            <cfloop from="1" to="#limit#" index="i">
                <cfif i MOD 2 EQ 0>
                    <span class="green">#i#</span>
                <cfelse>
                    <span class="blue">#i#</span>
                </cfif>
                <br>
            </cfloop>
            </cfoutput>
        </cfif>
    </div>
</body>
</html>