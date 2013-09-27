This is a personal account of how one developer managed to install Railo to test an existing codebase developed in Adobe ColdFusion and got them running side by side on the same set of files. The objective was to be able to easily compare how an application runs in ACF and ColdFusion. Because the technique relies on symlinks, it will only work on an OS where symlinks can be created, so I'm not sure if this is adaptable to Windows. 

I already had CF10 installed locally on the dev machine, and have been using the inbuilt web server to develop on. It is installed under Applications/ColdFusion10, and listens on port 8500.

I downloaded the OSX version of Railo Server with Tomcat 7 from http://www.getrailo.org/index.cfm/download/ and installed it under /Applications/Railo/ (Tomcat is essential to replicate this exact procedure, but I assume it should work under Jetty as well).

Then I messed around for awhile while I figured out how to access the web root from the browser. I expected it to be on either 8080 or 8888 from what I could find, but in fact tomcat was installed by default to listen on port 80. So after a time, I found the Railo welcome page at http://localhost. It might be helpful if the installer itself guided the first time user to this welcome page. Once I was there, a bit of critical information was revealed:

If you want to start running some code in this Railo instance, simply place it in the website's folder at: 

/Applications/Railo/tomcat/webapps/ROOT/

Note that the ColdFusion builtin webserver, Tomcat, is listening to port 8500, and Railo's builtin webserver, also Tomcat, is listening on port 80. It's essential of course that these port settings are different.

Being a bit lazy, the first thing I tried was to create an alias to my "test" ColdFusion application directory under /Applications/Railo/tomcat/webapps/ROOT/ which is something you can do simply in the Finder. When I browsed to localhost/test/ Railo complained it couldn't find the directory. Just to make sure, I tried localhost/test/testfile.cfm, same complaint. 

A little Google Fu revealed that symlinks and aliases are different, the main factor being that some applications don't recognize aliases, but generally they do recognize symlinks. Here's the reference I found:

http://gigaom.com/2011/04/27/how-to-create-and-use-symlinks-on-a-mac/

So I deleted the alias and opened Terminal. Typed in ln -s , dragged the path to my test directory from Finder into the Terminal window to avoid mistyping it, dragged the path to /Applications/Railo/tomcat/webapps/ROOT/ behind it and typed test at the end, and hit enter. Here's the whole command:

ln -s /Applications/ColdFusion10/cfusion/wwwroot/test /Applications/Railo/tomcat/webapps/ROOT/test

A test directory with an alias symbol on top of it immediately appeared under /Applications/Railo/tomcat/webapps/ROOT/ (Yes!)

Then I went to localhost/test/testFile.cfm and Railo served it correctly. (Yes!)

Then I opened /Applications/ColdFusion10/cfusion/wwwroot/test/testFile.cfm, made a change and saved it. The change showed up in localhost/test/testFile.cfm when I refreshed the page. (Perfect!) This demonstrated that I could change the file under CF10's wwwroot, check it in CF10 at localhost:8500, and then immediately check it in Railo at localhost. This is exactly what I want to do to confirm that ongoing development is compatible with Railo so that I can host this particular app (or any other) under Railo for my clients going forward.

Now that I had confirmed it worked with my test directory, I ran the following in Terminal:

ln -s /Applications/ColdFusion10/cfusion/wwwroot/pulical /Applications/Railo/tomcat/webapps/ROOT/pulical

Pulical is the name of the directory which houses the main application I'm working on. The directory with the alias symbol on it immediately appeared under /Applications/Railo/tomcat/webapps/ROOT/, but I got an error running it under localhost/pulical/ - it's not finding coldspring. Ah, ok, so I created a symlink for the coldspring directory:

ln -s /Applications/ColdFusion10/cfusion/wwwroot/coldspring /Applications/Railo/tomcat/webapps/ROOT/coldspring

And the login screen loaded. (Yes!) But it didn't look right. The styles were missing (boo ...) Logging in, it became apparent that Railo was outputting the correct source code, but stylesheets, javascript, and images were not being rendered. Hmmm ... 

A little digging on Google and I found this is a problem others have experienced. To test a little further, I copied a directory from another simple project from /Applications/ColdFusion10/cfusion/wwwroot/ to /Applications/Railo/tomcat/webapps/ROOT/ and sure enough, the source code was correct but css, js and images were not rendered. (Hope ...)

So I followed Igal's instructions here:

https://groups.google.com/forum/#!topic/railo/DmLUzaCGX_8

and added the following servlet and servlet mappings to /Applications/Railo/tomcat/webapps/ROOT/WEB-INF/web.xml

<servlet>
  <servlet-name>FileServlet</servlet-name>
  <description>File Servlet for static files</description>
  <servlet-class>railo.loader.servlet.FileServlet</servlet-class>
  <load-on-startup>2</load-on-startup>
</servlet>

<servlet-mapping>
  <servlet-name> FileServlet </servlet-name>
  <url-pattern>*.css</url-pattern>
</servlet-mapping>

<servlet-mapping>
  <servlet-name> FileServlet </servlet-name>
  <url-pattern>*.js</url-pattern>
</servlet-mapping>

<servlet-mapping>
  <servlet-name> FileServlet </servlet-name>
  <url-pattern>*.jpg</url-pattern>
</servlet-mapping>

<servlet-mapping>
  <servlet-name> FileServlet </servlet-name>
  <url-pattern>*.gif</url-pattern>
</servlet-mapping>

<servlet-mapping>
  <servlet-name> FileServlet </servlet-name>
  <url-pattern>*.png</url-pattern>
</servlet-mapping>

... saved web.xml and restarted Railo using the following commands in Terminal

/Applications/Railo/tomcat/bin/shutdown.sh
sudo /Applications/Railo/tomcat/bin/startup.sh

(not 100% sure if this is needed but did it anyway).

Then I refreshed the Railo view of the main application I'm working on at localhost/pulical and everything rendered correctly! (Yes!)

Lessons learned:

Tomcat's built in web server might need to be configured to render assets, but this is simple to do once you know how.
Symlinks work well to allow for efficient, side by side testing of ACF and Railo to ensure compatibility if you are thinking of migrating an app to Railo. 
I have what looks like only a few minor incompatibilities  to fix in a complex time management application that has taken over 2 years to develop so far. (The way it looks, most could simply be my programming errors that Railo is being more strict in detecting). I'm impressed. The only thing I'm concerned about so is a minor issue in the way PDFs are being rendered (grid lines missing if the table cell is empty ... ).