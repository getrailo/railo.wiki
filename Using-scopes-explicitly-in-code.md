Railo has delivered very many presentations about performance and code readability. Here is what they recommend to any of their customers and programmers:

1.      Scope everything BUT the closest scope
a.     In Functions this is the local scope
b.     In templates it is the variables scopt
c.     The above two do not scope

This is a simple rule to follow and therefore it is easy to understand. In order to support this pattern in Railo, just turn off scope cascading and that will help you scope accordingly.

2.      If you use the variables scope in Adobe Coldfusion even in Templates, this decreases the performance of variable accesses by factor 4!

a.     This is because ACF assumes there might be a local variable called variables first and then assumes it is the variables scope