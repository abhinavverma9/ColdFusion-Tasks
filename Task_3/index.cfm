<form method="post">
    <label>
      Name:
      <input type="text" name="division" />
    </label>
    <button type="submit">Submit</button>
</form>


<cfif structKeyExists(form, "division")>
  <cfset filteredList = "">

  <cfloop list="#form.division#" index="num" delimiters=",">
    <cfset num = trim(num)>
    <cfif num NEQ "" AND isNumeric(num) AND (val(num) MOD 3 EQ 0)>
      <cfset filteredList = listAppend(filteredList, num, ", ")>
    </cfif>
  </cfloop>

  <cfoutput>
    <cfif len(filteredList)>
      Filtered numbers: #filteredList#
    <cfelse>
      No valid numbers divisible by 3.
    </cfif>
  </cfoutput>
</cfif>