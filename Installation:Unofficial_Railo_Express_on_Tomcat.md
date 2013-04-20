== RAILO EXPRESS (TOMCAT) MAC OS X INSTALL (Unofficial) ==

Railo is a high speed open source CFML engine with a very intuitive admin interface to manage all your settings. You can test it in minutes on your Mac OS X desktop with the following install.

Railo Express (Tomcat) on Mac OS X is currently an unofficial bundle that's provided by Kai Koenig ([bloginblack.de](http://bloginblack.de), [@AgentK](http://twitter.com/AgentK)) and updated whenever deemed necessary. Feel free to use and provide feedback.

Current version:

Tomcat 7.0.39 and Railo 4.0.4.001


1. Go to [http://www.getrailo.org/index.cfm/download/] and download the following file:

'''Mac OSX''' railo-3.1.2.001-railo-express-macosx.zip

2. Move the downloaded Railo Express zip file to your Desktop and unzip it.

3. You should have a folder now titled 'railo-3.1.2.001-railo-express-macosx.'

[[http://www.getrailo.com/help/wiki/images/install_osx_jetty_express_desktop1.jpg]]

4. Rename the 'railo-3.1.2.001-railo-express-macosx' folder to 'railo' and delete the zip file.

[[http://www.getrailo.com/help/wiki/images/install_osx_jetty_express_desktop2.jpg]]

5. You have to use the Terminal application to start and stop Railo Express on Mac OSX.

So in your Application folder, scroll down to the Utilities folder and open the application Terminal.app.

[[http://www.getrailo.com/help/wiki/images/install_osx_jetty_express_openterminal.jpg]]

6. Now to get to the right directory to start Railo Express, you will use the change directory command by typing it as 'cd.'

So let's first get into the Desktop directory by typing 'cd Desktop' in the Terminal window.

Then press the enter/return button on your keyboard. If you see the word 'desktop' in the new line in the Terminal window, you are now in the Desktop directory.

Next type 'cd railo' in the Terminal window and press enter to get into the 'railo' directory where the Railo application resides. If you see the word 'railo' in the new line, you are successfully in thr railo directory.

And finally to start Railo Express, type './start' in the Terminal window and press enter to get a result similar to below, showing Railo Express has been started.

[[http://www.getrailo.com/help/wiki/images/install_osx_jetty_express_start.jpg]]

7. Now open your web browser and enter the following address:

[http://localhost:8888/]

That will automatically redirect you to the Railo admin login at:

[http://localhost:8888/railo-context/admin/web.cfm]

Congratulations, you're ready to enjoy Railo:)

[[http://www.getrailo.com/help/wiki/images/install_osx_jetty_express_railo.jpg]]

8. Bookmark this page for future use and enter a password to enter and manage your Railo admin.

You can now manage your datasources, mail server settings, cfx tags, etc.

[[http://www.getrailo.com/help/wiki/images/install_osx_jetty_express_admin.jpg]]

9. The root of your website is in the 'webroot' directory within the 'railo' directory on your Desktop.

[[http://www.getrailo.com/help/wiki/images/install_osx_jetty_express_webroot.jpg]]

10. The 'index.cfm' file in the 'webroot' directory by default redirects to the Railo admin.

You can overwrite it with whatever test application you're developting to become familiar with Railo.

11. To close the Railo Express server, simply return to your Terminal application window, and type './stop'

If it hangs for any reason as I experienced on one laptop, you can close the Terminal window with your mouse.

== Server Version Download & Install Options: ==

Railo Express is ideal for testing and developing on your desktop. For deployment on a server, download Railo Server at:

[[http://www.getrailo.org/index.cfm/download/]]

Or you can download one of the new installers at:

[[http://clubwheat.viviotech.net/beta/]]

== Additional Resources: ==
For further information on how to use Railo, you can visit the Wiki at:
[[http://wiki.getrailo.org/]]

You can also join the Railo Group to interact with the community at:

[[http://groups.google.com/group/railo]]