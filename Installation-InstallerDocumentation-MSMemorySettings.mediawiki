[[Installation-InstallerDocumentation| Documentation Home]]

== Updating Memory Settings ==

As your site grows and your memory needs increase, you will inevitably need to adjust the memory settings for the Railo Server JVM from it's default setting of 256MB of RAM. For most sites, this is quite small, but it's small by default so that it can be installed successfully on the majority of devices.

The memory settings of Railo's JVM is controlled by the Tomcat Service Control applet. This small program is produced by the excellent Tomcat foundation, and is highly versitle. Railo utilizes this service control because in a default install, Railo runs on top of a Tomcat instance.

To access the Railo/Tomcat service control, find the "Railo-Tomcat Service Control" icon in your start menu. On some OS's, like Windows 7, you have to run the service control as the Administrator. To do this simply RIGHT-CLICK the start-menu item, and select "Run As Administrator" from the menu that appears. Not running as the Administrator user will result in a "Permission denied" error.

[RAILO START MENU IMAGE]

Once the Railo Tomcat Service Control is open, click on the "Java" tab at the top. At the bottom of that screen you will see fields that give you the ability to control the minimum nd maximum JVM heap size. Update these to your preference, click OK, and restart the service. You should then have your selected JVM sizes allotted to Railo/Tomcat's JVM.

[RAILO JAVA TAB IMAGE]