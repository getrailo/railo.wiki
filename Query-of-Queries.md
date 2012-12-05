Query of queries are a way for you as a developer to filter results from an existing query. 

Take the following example:


	<cfquery name="myQuery">
		Select Name, Age, Location
		FROM People
	</cfquery>

You would now, in theory, have a list of names, ages and locations for all the people in a query called ``myQuery``

If you want to now filter the records in the above query, normally you would have to re-query the database, but with Railo you can actually run a query of that query by simply using another ``<cfquery>`` tag:


	<cfquery dbtype="query">
		SELECT Name, Age, Location FROM myQuery
		WHERE Age > 18 
		AND Age < 90
	</cfquery>