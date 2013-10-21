## Available scopes

### Local scopes

These scopes are not necessarily available between components in the same request -- in other words elements or variables in these scopes may be "out of scope" if set in one module and referred to in another. 

* arguments
* attributes
* caller
* this
* variables

### Global scopes

These scopes persist throughout a request or between requests, i.e. any code, in any module, can refer to these scopes.

* application
* cgi
* client
* cookie
* form
* request
* server
* session
* url

## What scope should I use in...?

### Custom tags

The variables scope of a custom tag is local to the custom tag only. It is safe to use that scope for any variables that you want to be available only within the tag itself.

## Further information required
* CGI scope reference