<!DOCTYPE html>
<html>
<head>
    <title>Task 15 - Component Invocation</title>
</head>
<body>
    <h2>Task 15: Multiply Function with Variable Arguments</h2>

    <h3>1. Using cfinvoke</h3>
    
    <!--- Call 1: multiply(1, 2) --->
    <cfinvoke component="Multiply" method="multiply" returnvariable="res1">
        <cfinvokeargument name="a" value="1">
        <cfinvokeargument name="b" value="2">
    </cfinvoke>
    <p>multiply(1, 2) = <cfoutput>#res1#</cfoutput></p>

    <!--- Call 2: multiply(1, 2, 3) --->
    <cfinvoke component="Multiply" method="multiply" returnvariable="res2">
        <cfinvokeargument name="a" value="1">
        <cfinvokeargument name="b" value="2">
        <cfinvokeargument name="c" value="3">
    </cfinvoke>
    <p>multiply(1, 2, 3) = <cfoutput>#res2#</cfoutput></p>

    <!--- Call 3: multiply(1, 2, 3, 4) --->
    <cfinvoke component="Multiply" method="multiply" returnvariable="res3">
        <cfinvokeargument name="a" value="1">
        <cfinvokeargument name="b" value="2">
        <cfinvokeargument name="c" value="3">
        <cfinvokeargument name="d" value="4">
    </cfinvoke>
    <p>multiply(1, 2, 3, 4) = <cfoutput>#res3#</cfoutput></p>

    <hr>

    <h3>2. Using cfobject</h3>
    
    <!--- Create the object --->
    <cfobject component="Multiply" name="objMultiply">

    <!--- Call methods on the object --->
    <p>multiply(1, 2) = <cfoutput>#objMultiply.multiply(1, 2)#</cfoutput></p>
    <p>multiply(1, 2, 3) = <cfoutput>#objMultiply.multiply(1, 2, 3)#</cfoutput></p>
    <p>multiply(1, 2, 3, 4) = <cfoutput>#objMultiply.multiply(1, 2, 3, 4)#</cfoutput></p>

    <hr>

    <h3>3. Using createObject()</h3>
    
    <cfset cpObj = createObject("component", "Multiply")>

    <p>multiply(1, 2) = <cfoutput>#cpObj.multiply(1, 2)#</cfoutput></p>
    <p>multiply(1, 2, 3) = <cfoutput>#cpObj.multiply(1, 2, 3)#</cfoutput></p>
    <p>multiply(1, 2, 3, 4) = <cfoutput>#cpObj.multiply(1, 2, 3, 4)#</cfoutput></p>

</body>
</html>