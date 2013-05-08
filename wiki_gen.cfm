<cfscript>
	wiki_path = "";
	varsionArr = listToArray(SERVER.railo.version, ".");
	version_Text = "#varsionArr[1]#_#varsionArr[2]#";
	
	tagList = getTagList();
	functionList = getFunctionList();	//functionList()


	//folder where we are placing everything

	rootFolder = "Reference/#version_Text#/";

	if(!directoryExists(expandPath(rootFolder))){
		DirectoryCreate(expandPath(rootFolder));
		writeOutput("Directory #rootFolder# Created");
	}

	TagDir = rootFolder & "Tags/";
	FuncDir = rootFolder & "Functions/";
	//Now create the tags and functions directories
	if(!directoryExists(expandPath(TagDir))){
		DirectoryCreate(expandPath(TagDir));
		writeOutput("Directory #TagDir# Created");
	}

	if(!directoryExists(expandPath(FuncDir))){
		DirectoryCreate(expandPath(FuncDir));
		writeOutput("Directory #FuncDir# Created");
	}

	prefix = "";
	ext = "mediawiki"
	tagprefix = prefix & "Tags:";
	functionprefix = prefix & "Functions:";

	filename = "#prefix#Tags_and_Functions.#ext#";
</cfscript>
<cfoutput>
<h1>Tag and Function writer Railo #version_Text#</h1>
<h2>Write #filename# file, which has a list of both</h2></cfoutput>





We have to make all tags and functions on this page alphabetical
<cfscript>
		sortedTags =  ListToArray(getTagList().cf.keyList());
		sortedTags.sort("textnocase", "asc");
		sortedFunctions = ListToArray(getFunctionList().keyList());
		sortedFunctions.sort("textnocase", "asc");
</cfscript>


<cfsavecontent variable="maindoc" trim="true">
= Documentation: #version_Text# Tags_and_Functions=
Below is the documentation for the tags and functions in Railo <cfoutput>#version_text#</cfoutput>. This documentation has been automatically generated with the script in wiki_gen.cfm (which is stored in the wiki's repository)
== Tags ==

<cfloop array="#sortedTags#" index="tag"><cfif tag EQ "x_" or tag EQ "_"><cfcontinue></cfif>
<cfset ti = getTagdata("cf", tag)>
<cfif ti.status NEQ "implemeted"><!--- TYPO on purpose --->
<cfoutput>* [[#TagDir#cf#tag#|cf#tag#]] - (#ti.status#)</cfoutput>
<cfelse>
<cfoutput>* [[#TagDir#cf#tag#|cf#tag#]]</cfoutput>
</cfif>
</cfloop>
== Functions ==

<cfloop array="#sortedFunctions#" index="fun"><cfif fun.startsWith("_")><cfcontinue></cfif>
<cfset fi = getfunctionData(fun)>
<cfif fi.status NEQ "implemeted"><!--- TYPO on purpose --->
<cfoutput>* [[#FuncDir##fun#|#fun#]] - (#fi.status#)	</cfoutput>	
<cfelse>
<cfoutput>* [[#FuncDir##fun#|#fun#]] </cfoutput>
</cfif>
</cfloop>
</cfsavecontent>

<cfset maindoc = Replace(maindoc, chr(10)&chr(10), "", "all")>


<pre>
	<cfoutput>
	#maindoc#
</cfoutput>
</pre>

<cffile action="write" file="#filename#" output="#maindoc#">

<h2>Now write all the tag pages</h2>
<cfloop collection="#tagList.cf#" item="tag"><cfif tag EQ "x_" or tag EQ "_"><cfcontinue></cfif>
<cfset tagInfo = getTagData("cf", tag)>
<!--- 
{|	table start
|+	table caption, optional; only between table start and first table row
|-	table row, optional on first row -- wiki engine assumes the first row
!	table header cell, optional. Consecutive table header cells may be added on same line separated by double marks (!!) or start on new lines, each with its own single mark (!).
|	table data cell, required! Consecutive table data cells may be added on same line separated by double marks (||) or start on new lines, each with its own single mark (|).
|}	table end
--->
<cfsavecontent variable="tagtext" trim="true">
<cfoutput>= cf#tagInfo.name# =
__TOC__
== Description ==
<nowiki>#tagInfo.description#</nowiki>
== Type ==
#tagInfo.type#
== Category ==

== Usage Syntax ==

== Attributes ==
{| 
|-
| '''Name'''
| '''Type'''
| '''Required'''
| '''Description'''
| '''Status'''
<cfloop collection="#tagInfo.attributes#" item="attr">
|-
| #attr#
| #tagInfo.attributes[attr].type#
| #tagInfo.attributes[attr].required#
| <nowiki>#tagInfo.attributes[attr].description#</nowiki>
| #tagInfo.attributes[attr].status#
</cfloop>
|}

== Example Usage ==
</cfoutput>
</cfsavecontent>

<!--- this we have to write to the proper folder--->
<cffile action="write" file="#TagDir#/cf#tag#.#ext#" output="#tagtext#">
<cfoutput>#TagDir#/cf#tag#.#ext#</cfoutput><br>
</cfloop>

<h2>Writing the Fucntions now</h2>
<!--- now to write the functions --->
<cfloop collection="#functionList#" item="fun">
<cfset fi = getFunctionData(fun)>
<cfsavecontent variable="funtext" trim="true"><cfoutput>
= #fi.name# =
__TOC__
== Description ==
<nowiki>#fi.description#</nowiki>
== Type ==
#fi.type#
== Category ==

== Usage Syntax ==

== Arguments ==
{| 
|-
| '''Name'''
| '''Type'''
| '''Required'''
| '''Description'''
| '''Status'''
<cfloop collection="#fi.arguments#" item="arg">
|-
| #attr#
| #fi.arguments[arg].type#
| #fi.arguments[arg].required#
| <nowiki>#fi.arguments[arg].description#</nowiki>
| #fi.arguments[arg].status#
</cfloop>
|}

== Example Usage ==	
</cfoutput>
</cfsavecontent>


<cffile action="write" file="#FuncDir##fun#.#ext#" output="#funtext#">
<cfoutput>#FuncDir##fun#.#ext#</cfoutput><br>
</cfloop>








<cfabort>
/* 

Example output


<div style="float:right">__TOC__</div>
= CreateDate =

== Description ==
<nowiki></nowiki>

== Category ==
Other

== Implemented ==


== Usage Syntax ==
<source lang="coldfusion">
CreateDate(year,month,day[,timezone])
</source>

== Return Information ==
{| class="tablelisting"
|-
| '''Return Type'''
| '''Return Description'''
|-
| datetime
| 
|}

== Arguments ==

{| class="tablelisting"
|-
| '''Name'''
| '''Type'''
| '''Required'''
| '''Position'''
| '''Default'''
| '''Description'''

|-
| year
| number
| Yes
| 1
| 
| <nowiki></nowiki>

|-
| month
| number
| Yes
| 2
| 
| <nowiki></nowiki>

|-
| day
| number
| Yes
| 3
| 
| <nowiki></nowiki>

|-
| timezone
| String
| No
| 4
| 
| <nowiki></nowiki>

|}


== Example Usage ==




*/