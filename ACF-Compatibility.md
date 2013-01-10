# Compatibility with Adobe ColdFusion &reg;

In general, Railo maintains a high level of compatibility with Adobe ColdFusion (ACF).  Below are some of the known issues, differences, and incompatibilities.

## Unsupported tags
* cfapplet
* cfgrid*
* cfreport*
* cftree
* cfformitem
* cfformgroup
* cfexchange*
* cfpresent*
* cfpod
* cflayout*
* cfmenu*
* cfprint
* cfslider
* cfsprydataset
* cftooltip
* cfcalendar
* cfNTauthenticate
* cfpdfform
* cfpdfformparam
* cfpdfsubform


Supported Tags with limitations

application
- the value"registry" is not supported for the attribute "clientstorage", but Railo supports "file" (stored in the local filesystem) or a cachename
(both not supported by ACF)

cfchart
- no support for the attributes gridlines, seriesPlacement,styles,tipbgcolor,tipstyle,xAxisType,yAxisType
- combined charts are not possible yet

cfcache
- no support for the attributes username, pasword

cfcomponent
- no support for the attributes style,namespace,serviceportname,serviceaddress,porttypename,wsdlfile,alias

cfdocument
- no support for the attributes backgroundvisible, fontembed, scale,evalAtPrint

cferror
- only support type "exception"

cffeed
- no support for the attributes columnMap

cfform
- no support for the attributes preserveData, archive and codebase,skin,with,height,preloader,timeout,wMode,accessible
- restricted support for attribute format, only value "html" is supported

cfindex
- no support for the attribute prefix,throwontimeout

cfinput
- no support for the attribute validateAt, enabled,visible,tooltip
- no support for xml and flash controls


cfinvoke
- no support for the attributes servicePort and timeout
- no support for xml and flash controls

cfinvokeargument
- no support for the attributes omit

cfldap
- no support for the attributes rebind

cflogin
- no support for the attributes idletimout and applicationtoken, cookiedomain

cfobject
- no support for corba and ejb

cfmail
- no support for the attributes maxrows,query,group,startrow,priority

cfpdf
- no support for the attributes ddxfile,flatten,inputfiles,isbase64,order,outputFiles,saveOption,showOnPrint,

cfpop
- no support for the attribute debug

cfsearch
- no support for the attribute previousCriteria

cfselect
- no support for the attribute label,height,width,tooltip,visible,edittable,

cftextarea
- no support for the attribute basepath,value,validate,tooltip,validateAt,html,richtext,skin,templatesXML,toolbar,toolbarOnFocus,wrap

cfx
- only java cfx tags are supported (c++ is supported but only experimentell)

Unsupported functions

isDDX
isPDFFile
getPrinterInfo
queryConvertForGrid
verifyClient
dotNetToCFType
<incomplete i think>

Supported functions with limitations

createObject
- no support for type corba and .NET

rand
- no support for "IBMSecureRandom" algorithm

Language & syntax

Here all deviations from ACF Syntax as well as a different runtime behavior are described.

Date comparison
The CFML Standard determines, that a string comparison in "if" clauses always has to be checked, whether the two compared strings could be date values, (e.g. <cfif "01/01/2000" EQ "01.01.00">). Railo only checks if both strings are dates if on at least one side of a comparison there is a date value. This checking is done at compile time. (e.g. <cfif query.lastAccess EQ "01.01.00">).
The reason for this is that only in rare cases the two strings contain date values. To check these strings for date values is very time consuming and only done if desired.
If you nevertheless want to check whether the two strings contain date values, you should use the function parseDateTime to translate a variable or a string into a date value. (e.g. <cfif parseDateTime(strDate) EQ parseDateTime("01.01.00"))

Date parsing
Railo does not support implicit parsing of a date value in the locale format (e.g. <cfif now() EQ "Wednesday, January 30, 2002 7:02:12 AM PST">).
In order to achieve this  you have to use the function parseDateTime (<cfif now() EQ parseDateTime("Wednesday, January 30, 2002 7:02:12 AM PST")>).
Again the reason for this is, that implicit parsing of strings to locale date formats is very time consuming.

Boolean values converted into a string
If you convert a boolean value into a string Railo generates the following values:
- true into "true"
- false into "false"

In ACF  a boolean will be converted into the above values only at compile time (literals). At runtime boolean values are converted as follows:
- true into "Yes"
- false into "No"

Example:
<cfoutput>#true#</cfoutput>
Output Railo and ACF: true

<cfoutput>#1 EQ 1#</cfoutput>
Output Railo: true
Output ACF: Yes


look for CFCs & in the Custom Tag directory
In ACF CFC's are searched, inside the customtag directory as well. In addition they are searched recursively in the sub directories of the customtag directory. 
This is not support by Railo by default, but you can define the custom tag directory as directory where Railo looks for CFCs and you can enable deep search.

Keys with Dot
If a variable key has a dot inside, you can address this as you had 2 keys.
Example:
variables["a.b.c"]="Susi";
writedump(variables["a.b.c"]); // is working in ACF and Railo
writedump(variables.a.b.c); // works in ACF but fails in Railo, there is no key "a" in the variables scope!
it is even worse, the following is working as well in ACF
variables["request.susi"]="Susi";
writedump(request.susi); // works in ACF even there is no key "susi" in the request scope! 

scope names cannot be overwritten
in ACF you can overlap scope names as follows, but only inside UDFs!
function test(string url){
    writeDump(arguments.url);// outputs the string passed in Railo and ACF
    writeDump(url);// in ACF outputs the string passed, in Railo the url scope
}
test("http://getrailo.org");
url="http://getrailo.org"; // same as variables.url="http://getrailo.org"; in railo and ACF

qry=querynew('url');
queryAddrow...
querySetCell...
<cfloop query="qry">
   <cfset _url=qry.url> <!--- in Railo and ACF qry.url is invoked  ---> 
   <cfset _url=url> <!--- in ACF qry.url is invoked in Railo the url scope ---> 
...

in railo scope names always comes first! we do not follow ACF here because the ACF behavior is inconsistent and makes it impossible to access the underlaying scope anymore in the function example.

Pass arrays to UDF "by value"
in ACF arrays are cloned before they are passed to a UDF, people name this also "pass by value"
Example:
function test(arr){
   arr[1]="Eis";
}
arr=["One"];
test(arr); // in ACF the passed array is not touched and still contains the value "One" at position 1.

you get the same behavior with Railo with help of the attribute "passby"
Example:
<cffunction name="test">
<cfargument name="x" type="array" passby="value">
...

no difference between dot and bracket notation
take this example:
function test(argNotPassed){
    var x=arguments['argNotPassed']; // assigns null to x in Railo and ACF
    var x=arguments.argNotPassed; // assigns null to x in Railo and throws a exception in ACF
}
test();

from our perspective it makes no sense to handle dot a bracket notations different

literal simple types are not stored as Strings
take the following example;
b=true;
n=1234.5678;

ACF stores this 2 literals as String, Railo as boolean and as double,
we store this always in the format the user has defined, for 3 reasons
- logic: the user expect that it is stored in this format in most cases
- performance: the chances are high that this values are used for math or boolean operation later, if we convert them to string, we have to convert them back to other types at runtime.
  example: max=1000000;for(1=0;i<max;i++); // ACF makes 1000000 string to number conversions in this case, Railo none!
  it is a much faster to convert from a boolean/double to a string as in the other direction.
- format: if you convert this values to something else where the format matters, you get the wrong result; example: serializeJson(123); // outputs "123" in ACF, not 123!