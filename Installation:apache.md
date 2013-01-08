This page is devoted to showing how you can connect the Apache Web Server to a Railo Installation. 

Generally the process is to proxy the requests over, but of course, there are many ways to do this. 

## Simple Proxy

A simple proxy could be in your Virtual Hosts apache file (such as httpd-vhosts.conf):

	<VirtualHost *:80>
	  ServerName railo.corfield.org
	  DocumentRoot /Users/scorfield/Sites
	  
	  ProxyRequests Off
		<Proxy *>
		  Order deny,allow
		  Allow from all
		</Proxy>
	  ProxyPass / http://localhost:8080/
	  ProxyPassReverse / http://localhost:8080/

	</VirtualHost>