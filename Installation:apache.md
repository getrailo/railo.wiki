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

## Load Balanced

This would be a load balanced way for multiple instances of Tomcat 
	<VirtualHost *:80>
		DocumentRoot "/Users/markdrew/Sites/mydomain.local/"
		ServerName mydomain.local
		DirectoryIndex index.cfm index.cfml index.html index.htm 

		<Directory />
		Options FollowSymLinks
		AllowOverride None
		Order deny,allow
		allow from all
		</Directory>
		
		<Proxy balancer://mycluster>
		BalancerMember ajp://mydomain.local:8080/ route=node1 loadfactor=1
		BalancerMember ajp://mydomain.local:8081/ route=node2 loadfactor=1
		ProxySet lbmethod=byrequests
	#	ProxySet stickysession=JSESSIONID
		</Proxy>
		ProxyPreserveHost On
		ProxyPass / balancer://mycluster/ nofailover=On

		<Location /balancer-manager>
		SetHandler balancer-manager

		Order Deny,Allow
		Deny from all
		Allow from all
		</Location>
	</VirtualHost>

