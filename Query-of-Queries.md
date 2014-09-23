## Introduction

Query of queries (QoQ) is a technique for manipulating/re-querying an existing query. 

## Usage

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

## Internals

Railo uses its own SQL implementation for QoQ; when that fails, HSQLDB is tried.<sup><a href="#fn1">&dagger;</a></sup>

[Railo's SQL implementation](https://github.com/getrailo/railo/blob/4.0/railo-java/railo-core/src/railo/runtime/sql/SelectParser.java) is a basic subset of ANSI92, but it is relatively fast. [HSQLDB is a more complete SQL implementation](http://hsqldb.org/doc/2.0/guide/sqlgeneral-chapt.html), but it is slow, as compared to Railo's implementation.

## Supported Constructs

Even though under the hood, Railo handles the fallback to HSQLDB automatically, it still can be useful to know what's possible with the fast Railo SQL implementation versus the slower, fallback HSQLDB SQL implementation.

### Railo's SQL Implementation

#### Keywords and Operators

At the time of this writing (Railo 4.2), the following were supported by [Railo's SQL implementation](https://github.com/getrailo/railo/blob/4.0/railo-java/railo-core/src/railo/runtime/sql/SelectParser.java):<sup><a href="#fn1">&dagger;</a></sup>

* <=
* <>
* =
* =>
* >
* >=
* !=
* ALL
* AND
* AS
* BETWEEN x AND y
* DESC/ASC
* DISTINCT
* FROM
* GROUP BY
* HAVING
* IN ()
* IS
* IS NOT NULL
* IS NULL
* LIKE
* NOT
* NOT IN ()
* NOT LIKE
* OR
* ORDER BY
* SELECT
* TOP
* UNION
* WHERE 
* XOR

#### Functions

TODO: Flesh this out.

### HSQLDB SQL Implementation

This is the fallback for when Railo's SQL implementation can't handle the QoQ syntax. See the [HSQLDB documentation](http://hsqldb.org/doc/2.0/guide/sqlgeneral-chapt.html) for details.

## Footnotes

* <sup><a name="fn1">&dagger;</sup> Railo Google Groups Post: [SQL syntax supported by query-of-queries?](https://groups.google.com/forum/#!topic/railo/RvbGHaJQ2DI)