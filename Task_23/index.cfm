<!DOCTYPE html>
<html>
<head>
    <title>Employment Application</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #ffffff;
            color: #333;
            margin: 20px;
        }
        h1 { font-size: 24px; margin-bottom: 5px; color: #000; font-weight: normal; }
        .subtitle { font-size: 14px; color: #666; margin-bottom: 20px; }
        .form-section { margin-bottom: 15px; }
        label { display: block; font-weight: bold; margin-bottom: 5px; font-size: 14px; }
        .required { color: red; }
        
        input[type="text"], select, input[type="file"] {
            padding: 5px;
            border: 1px solid #ccc;
            font-size: 14px;
        }
        
        /* Custom layout for specific fields */
        .date-inputs input { width: 40px; text-align: center; }
        .date-inputs span { font-size: 12px; color: #666; display: inline-block; width: 40px; text-align: center; }
        .calendar-icon { width: 20px; vertical-align: middle; }

        .salary-inputs input { width: 100px; text-align: right; }
        
        .name-inputs input { width: 140px; }
        .phone-inputs input { width: 50px; text-align: center; }
        
        .sub-label {
            font-size: 11px;
            color: #666;
            display: block;
            margin-top: 2px;
        }

        .radio-group label { font-weight: normal; display: inline; margin-right: 15px; }
        
        hr { border: 0; border-top: 1px dotted #ccc; margin: 20px 0; }

        .submit-btn {
            background-color: #e0e0e0;
            border: 1px solid #999;
            padding: 5px 15px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }
        .submit-btn:hover { background-color: #d0d0d0; }

        .error-message { color: red; font-size: 12px; display: none; }
        
        .alert-success { color: green; font-weight: bold; margin-bottom: 10px; }
        .alert-error { color: red; font-weight: bold; margin-bottom: 10px; }
    </style>
    <script>
        function validateForm(event) {
            let isValid = true;
            const errors = document.querySelectorAll('.error-message');
            errors.forEach(el => el.style.display = 'none');

            function showError(id, msg) {
                const el = document.getElementById(id + '-error');
                if (el) {
                    el.innerText = msg;
                    el.style.display = 'block';
                }
                isValid = false;
            }

            // Position
            const position = document.getElementById('position');
            if (position.value === "") {
                showError('position', "Please select a position.");
            }

            // Relocate
            const relocate = document.querySelector('input[name="relocate"]:checked');
            if (!relocate) {
                showError('relocate', "Please select if you are willing to relocate.");
            }

            // Start Date
            const mm = document.getElementById('startMonth').value.trim();
            const dd = document.getElementById('startDay').value.trim();
            const yyyy = document.getElementById('startYear').value.trim();
            if (mm === "" || dd === "" || yyyy === "") {
                showError('startDate', "Please enter a complete start date.");
            }

            // Name
            const firstName = document.getElementById('firstName').value.trim();
            const lastName = document.getElementById('lastName').value.trim();
            if (firstName === "" || lastName === "") {
                showError('name', "Please enter your full name.");
            }

            // Email
            const email = document.getElementById('email').value.trim();
            if (email === "") {
                showError('email', "Please enter your email address.");
            }

            // Phone
            const p1 = document.getElementById('phone1').value.trim();
            const p2 = document.getElementById('phone2').value.trim();
            const p3 = document.getElementById('phone3').value.trim();
            if (p1 === "" || p2 === "" || p3 === "") {
                showError('phone', "Please enter your full phone number.");
            }

            if (!isValid) {
                event.preventDefault();
                alert("Please fill in all required fields.");
            }
        }
    </script>
</head>
<body>

    <cfparam name="msg" default="">
    <cfparam name="msgClass" default="">
    <cfset emp = "">

    <cftry>
        <cfset emp = new Employee()>
        <cfset emp.initDB()>
    <cfcatch type="any">
        <cfset msg = "<strong>System Error during Initialization:</strong><br>" & cfcatch.message & "<br>" & cfcatch.detail>
        <cfset msgClass = "alert-error">
    </cfcatch>
    </cftry>

    <cfif structKeyExists(form, "submit") AND isObject(emp)>
        <cftry>
            <cfset resumePath = "">
            <!--- Upload Resume if provided --->
            <cfif len(trim(form.resume)) GT 0>
                 <cfset uploadDir = expandPath("./uploads/")>
                 <cfif not directoryExists(uploadDir)>
                     <cfdirectory action="create" directory="#uploadDir#">
                 </cfif>
                 <cffile action="upload" filefield="resume" destination="#uploadDir#" nameConflict="makeUnique" result="res">
                 <cfset resumePath = res.serverFile>
            </cfif>
            
            <!--- Construct Date --->
            <cfset fullStartDate = form.startMonth & "/" & form.startDay & "/" & form.startYear>
            
            <!--- Construct Phone --->
            <cfset fullPhone = form.phone1 & "-" & form.phone2 & "-" & form.phone3>
            
            <!--- Save to DB --->
            <cfset result = emp.saveApplication(
                position = form.position,
                relocate = structKeyExists(form, "relocate") ? form.relocate : "No",
                startDate = fullStartDate,
                portfolio = form.portfolio,
                resumeFile = resumePath,
                salaryDollars = val(form.salaryDollars),
                salaryCents = val(form.salaryCents),
                firstName = form.firstName,
                lastName = form.lastName,
                email = form.email,
                phone = fullPhone
            )>
            
            <cfif result>
                <cfset msg = "Application submitted successfully!">
                <cfset msgClass = "alert-success">
            <cfelse>
                <cfset msg = "There was an error saving your application.">
                <cfset msgClass = "alert-error">
            </cfif>
            
        <cfcatch type="any">
            <cfset msg = "Error: " & cfcatch.message>
            <cfset msgClass = "alert-error">
        </cfcatch>
        </cftry>
    </cfif>

    <h1>Employment Application</h1>
    <div class="subtitle">Infinity Box Inc.</div>
    <hr>

    <cfif len(msg)>
        <div class="#msgClass#"><cfoutput>#msg#</cfoutput></div>
    </cfif>

    <form action="index.cfm" method="post" enctype="multipart/form-data" onsubmit="validateForm(event)">
        
        <div class="form-section">
            <label>Which position are you applying for? <span class="required">*</span></label>
            <select name="position" id="position">
                <option value="">-Select-</option>
                <option value="Interface Designer">Interface Designer</option>
                <option value="Software Engineer">Software Engineer</option>
                <option value="System Administrator">System Administrator</option>
                <option value="Office Manager">Office Manager</option>
            </select>
            <div id="position-error" class="error-message"></div>
        </div>

        <div class="form-section">
            <label>Are you willing to relocate? <span class="required">*</span></label>
            <div class="radio-group">
                <label><input type="radio" name="relocate" value="Yes"> Yes</label>
                <br>
                <label><input type="radio" name="relocate" value="No"> No</label>
            </div>
            <div id="relocate-error" class="error-message"></div>
        </div>

        <div class="form-section">
            <label>When can you start? <span class="required">*</span></label>
            <div class="date-inputs">
                <input type="text" name="startMonth" id="startMonth" maxlength="2"> /
                <input type="text" name="startDay" id="startDay" maxlength="2"> /
                <input type="text" name="startYear" id="startYear" maxlength="4">
                <img src="https://img.icons8.com/ios-glyphs/30/000000/calendar.png" class="calendar-icon" alt="calendar">
                <br>
                <span>MM</span> &nbsp; <span>DD</span> &nbsp; <span>YYYY</span>
            </div>
            <div id="startDate-error" class="error-message"></div>
        </div>

        <div class="form-section">
            <label>Portfolio Web Site</label>
            <input type="text" name="portfolio" value="http://" style="width: 400px;">
        </div>

        <div class="form-section">
            <label>Attach a Copy of Your Resume</label>
            <input type="file" name="resume" id="resume">
            <div class="sub-label">Word or PDF Documents Only</div>
        </div>

        <div class="form-section">
            <label>Salary Requirements</label>
            <div class="salary-inputs">
                $ <input type="text" name="salaryDollars"> . <input type="text" name="salaryCents" style="width: 50px;">
                <br>
                <span style="display:inline-block; width: 115px; font-size:11px; color:#666;">Dollars</span>
                <span style="font-size:11px; color:#666;">Cents</span>
            </div>
        </div>

        <hr>
        <h3>Your Contact Information</h3>

        <div class="form-section">
            <label>Name <span class="required">*</span></label>
            <div class="name-inputs">
                <input type="text" name="firstName" id="firstName">
                <input type="text" name="lastName" id="lastName">
                <br>
                <span style="display:inline-block; width: 140px; font-size:11px; color:#666;">First</span>
                <span style="font-size:11px; color:#666;">Last</span>
            </div>
            <div id="name-error" class="error-message"></div>
        </div>

        <div class="form-section">
            <label>Email Address <span class="required">*</span></label>
            <input type="text" name="email" id="email" style="width: 100%;">
            <div id="email-error" class="error-message"></div>
        </div>

        <div class="form-section">
            <label>Phone <span class="required">*</span></label>
            <div class="phone-inputs">
                <input type="text" name="phone1" id="phone1" maxlength="3"> -
                <input type="text" name="phone2" id="phone2" maxlength="3"> -
                <input type="text" name="phone3" id="phone3" maxlength="4">
                <br>
                <span style="display:inline-block; width: 50px; font-size:11px; color:#666;">###</span> &nbsp;
                <span style="display:inline-block; width: 50px; font-size:11px; color:#666;">###</span> &nbsp;
                <span style="display:inline-block; width: 50px; font-size:11px; color:#666;">####</span>
            </div>
            <div id="phone-error" class="error-message"></div>
        </div>

        <button type="submit" name="submit" class="submit-btn">Submit</button>

    </form>
</body>
</html>