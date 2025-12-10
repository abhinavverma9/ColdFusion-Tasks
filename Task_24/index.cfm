<!DOCTYPE html>
<html>
<head>
    <title>Task 24 - Subscribe</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        body { font-family: sans-serif; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; font-weight: bold; margin-bottom: 5px; }
        input[type="text"], input[type="email"] { padding: 8px; width: 250px; }
        button { padding: 8px 15px; cursor: pointer; }
        #errorMsg { color: red; font-weight: bold; margin-left: 10px; }
        #successMsg { color: green; font-weight: bold; display: none; }
        #checkBtn { margin-left: 10px; }
    </style>
</head>
<body>
    <h2>Subscribe Form</h2>
    
    <cfset sub = new Subscribe()>
    <cfset sub.initDB()>

    <cfif structKeyExists(form, "submit")>
        <cfset result = sub.addSubscriber(form.firstName, form.email)>
        <cfif result>
            <p style="color:green; font-weight:bold;">Subscribed successfully!</p>
        <cfelse>
            <p style="color:red; font-weight:bold;">Error: Could not subscribe. Email might already exist.</p>
        </cfif>
    </cfif>

    <form method="post">
        <div class="form-group">
            <label for="firstName">First Name:</label>
            <input type="text" name="firstName" id="firstName" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email ID:</label>
            <input type="email" name="email" id="email" required>
            <button type="button" id="checkBtn">Check</button>
            <span id="errorMsg"></span>
        </div>

        <button type="submit" name="submit" id="submitBtn" disabled>Submit</button>
    </form>

    <script>
        $(document).ready(function() {
            $('#checkBtn').click(function() {
                var email = $('#email').val();
                if(email === "") {
                    $('#errorMsg').text("Please enter an email.");
                    return;
                }

                $.ajax({
                    url: 'Subscribe.cfc?method=checkEmail',
                    type: 'GET',
                    data: { email: email },
                    dataType: 'json',
                    success: function(exists) {
                        if (exists) {
                            $('#errorMsg').text("Mail id is already there");
                            $('#submitBtn').prop('disabled', true);
                        } else {
                            $('#errorMsg').text(""); // Clear error
                            $('#submitBtn').prop('disabled', false);
                            alert("Email is available!");
                        }
                    },
                    error: function() {
                        $('#errorMsg').text("Error checking email.");
                    }
                });
            });
            
            // Disable submit if email changes to prevent bypass
            $('#email').on('input', function() {
                 $('#submitBtn').prop('disabled', true);
                 $('#errorMsg').text("");
            });
        });
    </script>
</body>
</html>