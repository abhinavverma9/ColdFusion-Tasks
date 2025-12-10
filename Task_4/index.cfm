<cfset today = now()>
<cfset monthNumeric = dateFormat(today, "MM")>
<cfset monthWord = dateFormat(today, "mmmm")>

<cfset lastFriday = today>
<cfloop condition="dayOfWeek(lastFriday) NEQ 6">
  <cfset lastFriday = dateAdd("d", -1, lastFriday)>
</cfloop>

<cfset lastDayOfMonth = dateAdd("d", -1, dateAdd("m", 1, createDate(year(today), month(today), 1)))>

<h2>Date Details</h2>
<cfoutput>
  <p>Today's date: #dateFormat(today, "dddd, mmmm dd, yyyy")#</p>
  <p>Current month (numeric): #monthNumeric#</p>
  <p>Current month (word): #monthWord#</p>
  <p>Last Friday's date: #dateFormat(lastFriday, "dddd, mmmm dd, yyyy")#</p>
  <p>Last day of this month: #dateFormat(lastDayOfMonth, "dddd, mmmm dd, yyyy")#</p>
</cfoutput>

<h3>Last five days</h3>
<ul>
  <cfloop from="0" to="4" index="i">
    <cfset dayDate = dateAdd("d", -i, today)>
    <cfset dayName = dateFormat(dayDate, "dddd")>
    <cfset style = "">

    <cfif dayName EQ "Sunday">
      <cfset style = "color:red;">
    <cfelseif dayName EQ "Monday">
      <cfset style = "color:green;">
    <cfelseif dayName EQ "Tuesday">
      <cfset style = "color:orange;">
    <cfelseif dayName EQ "Wednesday">
      <cfset style = "color:yellow;">
    <cfelseif dayName EQ "Thursday">
      <cfset style = "color:black;font-weight:bold;">
    <cfelseif dayName EQ "Friday">
      <cfset style = "color:blue;">
    <cfelseif dayName EQ "Saturday">
      <cfset style = "color:red;font-weight:bold;">
    </cfif>

    <cfoutput>
      <li style="#style#">#dayName#: #dateFormat(dayDate, "mmmm dd, yyyy")#</li>
    </cfoutput>
  </cfloop>
</ul>

