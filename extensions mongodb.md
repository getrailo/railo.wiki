# MongoDB Cache Provider Extension

The Railo Server Mongo Cache Provider Extension allows you to use MongoDB as a key/value cache for your Objects (components), Templates, Queries and Resources (such as files etc).

MongoDB  is an open source, scalable, high-performance, schema-free, document-oriented database written in the C++ programming language. You can find out more information and download it from http://www.mongodb.org/


## Installation

**These instructions are geared towards the beta version currently**

Installing the MongoDB Cache Extension, is fairly straight forward. 

1. Go to the server administrator of your railo installation, for example: http://localhost/railo-context/admin/server.cfm

2. Under Extension/Applications you should see that under the "Not Installed" extensions there is "Mongo DB Cache"

  ![App listing](http://www.getrailo.com/help/wiki/images/extensions_mongodb_1_app_listing.png)

3. Select the "MongoDb Cache" radio button and click the "Install" Button.

4. In the next screen, you will get (currently) a blank screen with an "Install" button, click this button.

5. You will get a "MongoDBCache is now successfully installed" message. 


## Running MongoDB

We need to have a running MongoDB installation to connect to. This section will let guide you through getting MongoDB running.

1. Head to the MongoDB website and select downloads http://www.mongodb.org/downloads

2. Download the right version for your Operating System (the screenshots here are for OS X but you can just follow the instructions included in the zip file for your operating system)

3. Unzip the file you downloaded, and place it somewhere useful (in this case we put it in Applications/mongodb)

  **You can follow the MongoDB QuickStart for your specific Operating System at http://www.mongodb.org/display/DOCS/Quickstart**

4. Create a directory in the root called /data/db through the terminal:

  ```
 $ mkdir -p /data/db
  ```

5. In the terminal now head to the MongoDB install directory and start the server

  ```
 $ sudo /Applications/mongodb/bin/mongod
  ```

6. Now you have MongoDB running you should get a screen like:

  ![App running](http://www.getrailo.com/help/wiki/images/extensions_mongodb_2_apprunning.png)

## Creating a cache connection

  1. In the Railo Administrator, Go to Services/Cache and define a new cache connection, by giving it a name "mongo_test" and selecting the "MongoDBCache" type

  ![New Connection](http://www.getrailo.com/help/wiki/images/extensions_mongodb_4_newconnection.png)

  2. In the next screen, define the Server Host (default `localhost:27017` if you are installing the database locally), the Database "mongo_test" and finally enter the Collection name "mongo_test"

  ![Connection Details](http://www.getrailo.com/help/wiki/images/extensions_mongodb_5_connection_details.png)

  3. You can set it as the default cache for various functions, in this example you can set it as the default Object cache.

  4. Finally, click "Submit" to save the connection

### Max Connection per Host

This define how many simultaneous connections will be allowed. While this value can be increased if you run in a very intense system use this setting with care.

### Authentication

To be able to authenticate with the provided credentials the 'admin' database over the mongodb machine must have this user setted up. Refer to guide http://www.mongodb.org/display/DOCS/Security+and+Authentication guide. I strongly recommend ( following mongoDB docs ) that you manage the authentication to your mongoDB server restricting the access to the machine in place of using the basic mongoDB authentication system. 

### Persist over server restart

This says to your cache if it has to drop the all the data stored when you restart your server. _If you are running mongoDB using Replica Sets ( cluster of many mongoDB instances ) set this to NO cause restarting a single server should drop the whole data replicated in the cluster._

### Replica Sets

MongoDB support a replication mode of the data over a cluster called Replica Sets: http://www.mongodb.org/display/DOCS/Replica+Sets . Here is where MongoDB really shines cause the replication is really effective and the automatic failover is running great. To allow your cache to use the whole Replica Sets add all the host that join the Sets into the hosts textarea ( one for line ). If a node in the sets goes down the cache will wait that a new master is elected and will go serving your data.
 
_Run MongoDB using the replication is strongly recommended. Visit this page for more info about durability: http://www.mongodb.org/display/DOCS/Durability+and+Repair_
