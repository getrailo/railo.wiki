# Welcome to Railo Server

Welcome to Railo Server!  Railo Server is a fast, free, easy-to-use open-source web application server.  It will get you up and running in minutes, and with it you can deploy powerful CFML web applications across many platforms.

Want to get started with Railo Server straight away?  Our [[Getting started with Railo Server]] page will show you how to download our standalone version, and guide you through your first code.

If you're new to Railo Server, you might want to read a bit more about [[Why Railo Server's great]], otherwise feel free to get stuck into the documentation.  Remember, there's always help available -- see the section [[How to get help]] to find out more.

## Railo Server documentation
1. [[Getting to know Railo Server]]
    1. What do you get with Railo Server?
    1. About CFML
        * A quick summary of CFML
        * How the language developed
    1. Railo Server & CFML compared with...
        * Comparisons between CFML and other languages 
    1. Quick history of Railo Server
        * How Railo Server came to be
        * How the company came about
        * The recent investment & the solid future
1. [[Railo Server features & specifications]]
    * General features
    * Specifications
    * Platform support
    * System requirements
    * Database support
    * Built-in services, e.g. support for S3, caching, etc.
    * Fashion features
1. [[Getting started with Railo Server]]
    1. Downloading the non-installed version
    1. Your first Railo Server template
1. [[Installation & configuration]]
    1. Basic installation guides
        * Express version
        * Tomcat installer
    1. Advanced installations
        * WAR deployment
        * JAR deployment
    1. Testing your installation
    1. Installation troubleshooting
    1. Contexts, domains & aliases
    1. Upgrading from Railo Server 3 to Railo Server 4
    1. Third-party libraries in Railo Server
    1. About web.xml
1. [[Railo Server versions]]
    1. Version history (latest first)
    1. Upcoming versions
    1. Release notes
    1. How does Railo Sever vX compare with ACF vX? 
    1. What new features do I need to learn in Railo Server vX?
        * Things that are in the equivalent ACF version
        * Special enhancements to Railo Server in this version
    1. Railo Server compatibility aims
        * Probably needs a statement from Railo.
    1. Compatibility with apps & frameworks
1. [[Developing with Railo Server]]
    * _Please see section below_
1. [[Deploying Railo Server apps]]
    1. Securing Railo Server 
    1. Ways to deploy apps
    1. Making friendly URLs / removing index.cfm
        * Variety of methods to achieve the above, e.g. 
            * Apache 
            * IIS
    1. Tips & tricks for getting your app production-ready.
    1. Customising error pages, startup pages, 404 pages, etc. 
    1. Using Railo Server without a web server
    1. Using Railo Server's CLI
    1. Deploying apps to cloud-based infrastructure
    1. Deploying apps to Amazon's AWS Elastic Beanstalk service
    1. Using Railo Server in Java
    1. Compiling your application
    1. Creating and using Railo archives
    1. Clustering & failover
1. Managing Railo Server apps
    1. Railo Server administrator
    1. Customising the Railo Server startup parameters
    1. Diagnostics & system management tips
    1. Admin plugins
    1. Railo Server folders & files
    1. Administrating Railo Server with CFADMIN
    1. Upgrading your Railo Server version
        * Patching Railo Server behind a proxy
1. Useful resources & further reading
    1. Official Railo sites
    1. Mailing lists
    1. Blogs
    1. Books
1. Developing & debugging Railo Server
    1. Developing Railo Server FAQs
    1. Railo Server source code
    1. Building Railo Server from source
    1. Railo Server Bug Tracker
    1. Railo Server Feature Request Tracker
    1. Contributor's Agreement
1. Non-technical FAQs
    1. Railo Server licensing

## Developing applications with Railo Server

Please feel free to add ideas and comments to this section.

* Notes & ideas for the developing applications section
    * Concepts
    * Tags and functions
    * Practices

    * Tutorials
        * Using Java libraries in Railo Server

    * Serialising data with Railo Server
    * Object-oriented CFML
        * Railo Server magic functions
        * Implicity conversions
    * ORM
    * Event gateways
    * Compatibility with CFML
        * Unsupported functions
        * Enhanced functions
        * General deviations
        * Language & syntax differences
    * New tags in Railo
    * Tag reference
    * Function reference
    * Application.cfc & application settings
    * CGI scope reference
    * Reserved words
    * Integration with other systems, e.g. databases, message queues & search engines
    * Design patterns in Railo Server
    * Sample applications
        * This could be examplar code samples
    * Best practices / Railo Server architectural patterns
    * Description of Railo Server language features
    * General differences between ACF & Railo Server
    * Railo-Server-only concepts
        * File system types
        * Railo Server resource bundles
        * Directory placeholders
        * Working with Caches
        * Working with Datasources
        * Working with Resources (and Mappings)
        * Writing CFSCRIPT vs Tags
          * CFSCRIPT based tags
    * Enhancing Railo Server 
        * Creating built-in tags
        * Creating built-in functions
        * Extending Railo Server with Java
            * Where to install external libraries
        * Extending Railo Server with CFXs (deprecated really?) 
        * Railo Server Extensions
            * Using Railo Server Extensions
            * Available extensions
                * CouchDB
                * Membase
                * MongoDB
                * Infinispan
                * etc
            * Building your own extensions
        * Creating your own Event Gateway types
    * Secure development
    * Editors / IDEs
    * Unit testing & continuous integration with Railo Server
    * Debugging
        * Changing dump template
    * How to get help
        * Mailing lists
        * Reporting bugs