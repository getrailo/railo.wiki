
# Adding your plugin to a separate section
Plugins written for the Railo Server/Web Administrators until version 3.3 would all appear under the section called _Plugins_


There are times when you want your plugin to appear in a different menu group, for example the _Log Analyzer_ plugins should be under either the _Server_ or _Development_ sections. 

The definition of the location for the menu entry is defined in a file called: `language.xml`

In there just define the tag:
  <languages action="services">

which then determines in which section the menu entry should appear. It will appear at the end of the group and at the moment the position is not changeable.
