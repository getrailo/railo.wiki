[[Railo4cPanel| Documentation Home]]

== WHM/cPanel Version Support ==
The Railo4cPanel Installer has been tested on the following:
* WHM 11.34.1 (build 7)

... additional WHM/cPanel versions may function but have not been tested.

== Memory ==
The following recommendations are for the entire VM or server that you will be installing to:

* Minimum: 2 GB RAM
* Recommended: 3 GB RAM or greater.

In order to start up properly, Railo's instance of Tomcat will require 256 MB of available memory that its JVM can allocate to itself. Tomcat will fail to start on systems that do not meet this free memory requirement.

== Disk Space ==
* A minimum of 650 MB Disk space is required for installation.

== Web Server Support ==
* Apache 2.2

No other web server support is planned at this time.

== EasyApache Tomcat Support ==
You may run Railo4cPanel in tandem with (at the same time as) EasyApache's instance of Tomcat. Railo4cPanel has been designed to use alternative Tomcat ports so that it can function in conjunction with existing Tomcat installations on cPanel systems.

<br>
[[Railo4cPanel| Documentation Home]]