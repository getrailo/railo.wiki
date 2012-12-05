Query of queries are a way for you as a developer to filter results from an existing query. 

Take the following example:


``	
	<cfquery name="myQuery">
		Select Name, Age, Location
		FROM People

	</cfquery>

``

You would now, in theory, have a list of names, ages and locations for all the people in a query called ``myQuery``