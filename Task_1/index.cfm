<form method="post">
  <label>
    Name:
    <input type="text" name="rating" />
  </label>
  <button type="submit">Submit</button>
</form>

<cfif structKeyExists(form, "rating")>
  <cfif form.rating EQ 5>
      Result: Very Good
  <cfelseif form.rating EQ 4>
      Result: Good
  <cfelseif form.rating EQ 3>
      Result: Fair
  <cfelseif form.rating GT 0 AND form.rating LT 3>
      Result: Ok
  </cfif>
</cfif>