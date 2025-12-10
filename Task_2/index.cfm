<form method="post">
  <label>
    Name:
    <input type="text" name="rating" />
  </label>
  <button type="submit">Submit</button>
</form>

<cfif structKeyExists(form, "rating")>
  <cfswitch expression="#form.rating#">
    <cfcase value="5">
      Result: Very Good
    </cfcase>
    <cfcase value="4">
      Result: Good
    </cfcase>
    <cfcase value="3">
      Result: Fair
    </cfcase>
    <cfcase value="1,2">
      Result: Ok
    </cfcase>
    <cfdefaultcase>
      Result: Please enter a rating between 1 and 5.
    </cfdefaultcase>
  </cfswitch>
</cfif>
