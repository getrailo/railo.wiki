# web.xml

Railo is a Servlet, and therefore it runs inside a Servlet Container, e.g. Jetty, Tomcat, etc. (with the exception of the CLI).  The servlet container abides by the Java Servlet Specification, and thus some of the configuration settings are stored in a file named web.xml

Most Servlet Containers use two configuration files:

1. A Global (Servlet-Container-wide) web.xml file.  For example, in Jetty that is the {Jetty}/etc/webdefault.xml and in Tomcat it is at {Tomcat}/conf/web.xml
2. A Local (Context-specific) web.xml which is located at {Your-Website}/WEB-INF/web.xml

When the Servlet Container starts up, the Global configuration file is read, and if the Local web.xml exists, it is read as well and overrides the Global settings.

Below are the settings for the servlets that ship with Railo.  Some of the values are commented out (using standard XML comments), and can be un-commented and modified as needed.  The Servlets usually have good default values so if you don't need to change them they can be used without any init-param(s).

The Railo CFML Servlet is the main servlet for Railo and is always required.  The other servlets are optional, and can be disabled (by either commenting out, or completely removing the section) if you are not using the services that they provide.

<a name="Railo"/>
## Railo CFML Servlet - The Main Railo Servlet

    <!-- ===================================================================== -->
    <!-- Railo CFML Servlet - this is the main Railo servlet                   -->
    <!-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
    <servlet id="Railo">
      <description>Railo CFML Engine</description>
      <servlet-name>CFMLServlet</servlet-name>    
      <servlet-class>railo.loader.servlet.CFMLServlet</servlet-class>
      <!-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
      <!-- to specify the location of the Railo Server config and libraries,   -->
      <!-- uncomment the init-param below.  make sure that the param-value     -->
      <!-- points to a valid folder, and that the process that runs Railo has  -->
      <!-- write permissions to that folder.  leave commented for defaults.    -->
      <!--
      <init-param>
        <param-name>railo-server-root</param-name>
        <param-value>/var/Railo/config/server/</param-value>
        <description>Railo Server configuration directory (for Server-wide configurations, settings, and libraries)</description>
      </init-param>
      !-->
      <!-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
      <!-- to specify the location of the Web Contexts' config and libraries,  -->
      <!-- uncomment the init-param below.  make sure that the param-value     -->
      <!-- points to a valid folder, and that the process that runs Railo has  -->
      <!-- write permissions to that folder.  the {web-context-label} can be   -->
      <!-- set in Railo Server Admin homepage.  leave commented for defaults.  -->
      <!--
      <init-param>
        <param-name>railo-web-directory</param-name>
        <param-value>/var/Railo/config/web/{web-context-label}/</param-value> 
        <description>Railo Web Directory (for Website-specific configurations, settings, and libraries)</description>
      </init-param>
      !-->
      <load-on-startup>1</load-on-startup>
    </servlet>
    
    <servlet-mapping>
      <servlet-name>CFMLServlet</servlet-name>
      <url-pattern>*.cfc</url-pattern>
      <url-pattern>*.cfm</url-pattern>
      <url-pattern>*.cfml</url-pattern>   
      <url-pattern>/index.cfc/*</url-pattern>
      <url-pattern>/index.cfm/*</url-pattern>
      <url-pattern>/index.cfml/*</url-pattern>
      
      <!-- url-pattern>*.cfm/*</url-pattern !-->
      <!-- url-pattern>*.cfml/*</url-pattern !-->
      <!-- url-pattern>*.cfc/*</url-pattern !-->
      <!-- url-pattern>*.htm</url-pattern !-->
      <!-- url-pattern>*.jsp</url-pattern !-->
    </servlet-mapping>


<a name="REST"/>
## REST Servlet - for processing RESTful services

If you need to enable REST web services, add the xml snippet below to your Global or Local (see above) web.xml configuration file.

    <!-- ===================================================================== -->
    <!-- Railo REST Servlet - handles Railo's RESTful web services             -->
    <!-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
    <servlet id="RESTServlet">
      <description>Railo Servlet for RESTful services</description>
      <servlet-name>RESTServlet</servlet-name>    
      <servlet-class>railo.loader.servlet.RestServlet</servlet-class>
      <load-on-startup>2</load-on-startup>
    </servlet>  

    <servlet-mapping>
      <servlet-name>RESTServlet</servlet-name>
      <url-pattern>/rest/*</url-pattern>
    </servlet-mapping>


<a name="MessageBroker"/>
## MessageBroker Servlet - Flex Gateway
    <!-- ===================================================================== -->
    <!-- Railo MessageBroker Servlet - Flex Gateway                            -->
    <!-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
    <!-- * ATTENTION - ATENCION - ACHTUNG  -  ATTENTION - ATENCION - ACHTUNG * -->
    <!-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
    <!-- messageBrokerId must be unique for each defintion of the MessageBroker-->
    <!-- Servlet.  if you use the MessageBroker Servlet and define it in more  -->
    <!-- than one xml file, you must uncomment the messageBrokerId init-param  -->
    <!-- and set a different value in each definition.                         -->
    <!-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
    <servlet id="MessageBrokerServlet">
      <description>Railo Servlet for Flex Gateway</description>
      <servlet-name>MessageBrokerServlet</servlet-name>
      <display-name>MessageBrokerServlet</display-name>
      <servlet-class>flex.messaging.MessageBrokerServlet</servlet-class>
      <!-- init-param>
        <param-name>services.configuration.file</param-name>
        <param-value>/WEB-INF/flex/services-config.xml</param-value>
      </init-param !-->
      <!-- init-param>
        <param-name>messageBrokerId</param-name>
        <param-value>_default_</param-value>
      </init-param !-->
      <!-- load-on-startup>2</load-on-startup !-->
    </servlet>

    <servlet-mapping>
      <servlet-name>MessageBrokerServlet</servlet-name>
      <url-pattern>/flex2gateway/*</url-pattern>
      <url-pattern>/flashservices/gateway/*</url-pattern>
      <url-pattern>/messagebroker/*</url-pattern>
    </servlet-mapping>


<a name="AMF"/>
## AMF Servlet - Flash Gateway

The configuration for the AMF Servlet is not included with the Railo distributions by default anymore.  It 
is presented here in case you want to use it.

    <!-- ===================================================================== -->
    <!-- Railo AMF Servlet - Flash Gateway                                     -->
    <!-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
    <servlet id="AMFServlet">
      <servlet-name>AMFServlet</servlet-name>
      <description>AMF servlet for flash remoting</description>
      <servlet-class>railo.loader.servlet.AMFServlet</servlet-class>
    </servlet>

    <servlet-mapping>
      <servlet-name>AMFServlet</servlet-name>
      <url-pattern>/openamf/gateway/*</url-pattern>
    </servlet-mapping>