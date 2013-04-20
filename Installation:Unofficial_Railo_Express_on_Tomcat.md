== RAILO EXPRESS (TOMCAT) MAC OS X INSTALL (Unofficial) ==

Railo is a high speed open source CFML engine with a very intuitive admin interface to manage all your settings. You can test it in minutes on your Mac OS X desktop with the following install.

Railo Express (Tomcat) on Mac OS X is currently an unofficial bundle that's provided by Kai Koenig ([bloginblack.de](http://bloginblack.de), [@AgentK](http://twitter.com/AgentK)) and updated whenever deemed necessary. Feel free to use and provide feedback.

Note: You need to have a working installation of Java 6 or Java 7 on your machine. On OS X that would _usually_ be the case.

Current version:

Tomcat 7.0.39 and Railo 4.0.4.001

1. Go to [https://mega.co.nz/#!m0IUhYDR!abAZeAh-dukXRw8EpMHV8lWAhGpyXuiyHhpvrNouaKw] (best experience with Chrome) and download the following file:

Railo_Express_4.0.4.001_Apache_Tomcat_7.0.39.zip

2. Move the downloaded Railo Express zip file to a folder of your choice (I usually use /Applications) and unzip it.

3. You should have a folder now titled 'Railo_Express_4.0.4.001_Apache_Tomcat_7.0.39'

4. Rename the 'Railo_Express_4.0.4.001_Apache_Tomcat_7.0.39' folder to 'railo' and delete the zip file.

5. You have to use the Terminal application to start and stop Railo Express Tomcat on Mac OSX.

In your Applications folder, scroll down to the Utilities folder and open the application Terminal.app.

6. Now to get to the right directory to start Railo Express, you will use the change directory command by typing it as 'cd'.

From here I assume you've installed the Railo Express package into /Applications/railo.

So let's first get into the Railo directory by typing 'cd /Applications/railo' in the Terminal window.

Then press the enter/return button on your keyboard. If you see the word 'railo' in the new line in the Terminal window, you are now in the right directory. You can also always check where you are using the 'pwd' command.

And finally to start Railo Express on Tomcat, type 'bin/catalina.sh start' in the Terminal window and press enter to get a result similar to below, showing Railo Express has been started.

Using CATALINA_BASE:   /Applications/railo
Using CATALINA_HOME:   /Applications/railo
Using CATALINA_TMPDIR: /Applications/railo/temp
Using JRE_HOME:        /System/Library/Java/JavaVirtualMachines/1.6.0.jdk/Contents/Home
Using CLASSPATH:       /Applications/railo/bin/bootstrap.jar:/Applications/railo/bin/tomcat-juli.jar

7. Now open your web browser and enter the following address:

[http://localhost:8080/]

This should render the "Welcome to Railo 4.0" (with working styles and images on the page).

That will automatically redirect you to the Railo admin login at:

[http://localhost:8080/railo-context/admin/web.cfm]

Congratulations, you're ready to enjoy Railo:)

[[http://www.getrailo.com/help/wiki/images/install_osx_jetty_express_railo.jpg]]

8. Bookmark this page for future use and enter a password to enter and manage your Railo admin.

You can now manage your datasources, mail server settings, cfx tags, etc.

[[http://www.getrailo.com/help/wiki/images/install_osx_jetty_express_admin.jpg]]

9. The root of your website is in the 'webapps/ROOT' directory within the 'railo' directory on your Desktop.

10. To close the Railo Express server, simply return to your Terminal application window, and type 'bin/catalina.sh stop'

If it hangs for any reason, you can just close the Terminal window with your mouse.

== Additional Resources: ==

You can also join the Railo Group to interact with the community at:

[[http://groups.google.com/group/railo]]