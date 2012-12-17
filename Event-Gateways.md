<p id="wikiContent">
<div style="page-break-inside:	avoid;">
<table align="right">
<tr>
<td><table id="toc" class="toc" summary="Contents">
<tr>
<td>
<div id="toctitle">
<h2>Contents</h2>
</div>
<ul>
<ul>
<li class="toclevel-1"><a href="#How_does_an_Event_Gateway_work.3F">How does an Event Gateway work?</a>
</li>
<li class="toclevel-1"><a href="#Which_gateways_are_available">Which gateways are available</a>
</li>
<ul>
<li class="toclevel-2"><a href="#Directory_watcher">Directory watcher</a>
</li>
<ul>
<li class="toclevel-3"><a href="#Filters">Filters</a>
</li>
</ul>
<li class="toclevel-2"><a href="#Mail_watcher">Mail watcher</a>
</li>
</ul>
<li class="toclevel-1"><a href="#Location_of_the_gateway_files">Location of the gateway files</a>
</li>
<li class="toclevel-1"><a href="#How_to_use_the_Event_gateway">How to use the Event gateway</a>
</li>
<ul>
<li class="toclevel-2"><a href="#Some_considerations_on_creating_a_listener_cfc">Some considerations on creating a listener cfc</a>
</li>
</ul>
<li class="toclevel-1"><a href="#Installation">Installation</a>
</li>
<ul>
<ul>
<li class="toclevel-2"><a href="#Example">Example</a>
</li>
</ul>
</ul>
<li class="toclevel-1"><a href="#Debugging_your_gateway_implementation">Debugging your gateway implementation</a>
</li>
<li class="toclevel-1"><a href="#Using_cfadmin_with_Event_gateways">Using cfadmin with Event gateways</a>
</li>
<ul>
<ul>
<li class="toclevel-2"><a href="#Add_or_update_a_gateway_instance:">Add or update a gateway instance:</a>
</li>
<li class="toclevel-2"><a href="#Remove_a_gateway_instance:">Remove a gateway instance:</a>
</li>
</ul>
</ul>
<li class="toclevel-1"><a href="#Create_your_own_Event_Gateway_type">Create your own Event Gateway type</a>
</li>
</ul>
</ul></td></tr></table>

</td></tr></table></div>
<p><b>Please note that Event Gateways are still in Beta in Railo 3.2. Functionality might still change.</b>
</p><a id="How_does_an_Event_Gateway_work.3F" name="How_does_an_Event_Gateway_work.3F"></a><h2>How does an Event Gateway work?</h2>
<p>An event gateway is a process which is continuously running. While running, it is doing the following: &#60;cfsleep&#62; for a specific time (the &#34;interval&#34;), then doing what it is designed for (checking changes in a directory, polling a mailserver, etcetera). And after that, it goes to &#60;cfsleep&#62; again.
This looping and sleeping does not count for all types of event gateways btw. A socket gateway for example just instantiates a java socket server.
</p>
<p>This &#34;doing what it is designed for&#34;, will be explained in more detail underneath.
</p>
<a id="Which_gateways_are_available" name="Which_gateways_are_available"></a><h2>Which gateways are available</h2>
<p>Railo 3.2 ships with 2 gateways: a Directory watcher, and a Mail watcher.
</p>
<a id="Directory_watcher" name="Directory_watcher"></a><h3>Directory watcher</h3>
<p>This event gateway checks a given directory for file changes. These changes (events) can be:
</p>
<ul>
<li>new files
</li>
<li>changed files
</li>
<li>removed files
</li></ul>

<p>When this gateway starts, it first takes a snapshot of the current state of the directory. This is the starting point, from where changes are calculated.
</p>
<p>Please note that the files in this first snapshot are NOT seen as changes! So if you already have some files in the directory you want to watch, then these files are not seen as &#34;new file&#34; when the gateway starts. Also, when Railo (or your whole server) restarts, then any changes which happened within this time are not seen, and will not be picked up when the Directory watcher starts up again.
</p>
<a id="Filters" name="Filters"></a><h4>Filters</h4>
<p>You can apply filters for what you exactly want to watch changes for:
</p>
<ul>
<li><b>Watch subdirectories</b>: same as the &#34;Recurse&#34; option in &#60;cfdirectory&#62; and directoryList()
</li>
<li><b>Extensions</b>: an optional list of comma delimited file extensions. The default is &#34;*&#34;, which obviously means &#34;all files&#34;.
</li></ul>

<p>Note: the Extensions setting might be changed in the near future, due to an <a class="externallink" href="https://jira.jboss.org/browse/RAILO-1045" rel="nofollow" title="https://jira.jboss.org/browse/RAILO-1045">enhancement request</a>.
</p>
<a id="Mail_watcher" name="Mail_watcher"></a><h3>Mail watcher</h3>
<p>This gateway checks a given POP mailbox for new mail. Since it only checks for new mail, all emails in the POP box with a date lesser then the startup time will be ignored.
</p>
<a id="Location_of_the_gateway_files" name="Location_of_the_gateway_files"></a><h2>Location of the gateway files</h2>
<p>The event gateways are written in CFML! This means you can easily see how they work, and you can also create your own, for example by rewriting the existing ones.
</p>
<p>The 2 gateways are located in:
</p>
<ul>
<li>{Railo-web}/railo/gateway/railo/extension/gateway/DirectoryWatcher.cfc
</li>
<li>{Railo-web}/railo/gateway/railo/extension/gateway/MailWatcher.cfc
</li>
<li>{Railo-install}/lib/railo-server/context/gateway/railo/extension/gateway/DirectoryWatcher.cfc
</li>
<li>{Railo-install}/lib/railo-server/context/gateway/railo/extension/gateway/MailWatcher.cfc
</li></ul>

<p>Where {Railo-web} is the &#34;WEB-INF&#34; directory in your webroot directory (by default), and {Railo-install} is the Railo installation directory.
</p>
<a id="How_to_use_the_Event_gateway" name="How_to_use_the_Event_gateway"></a><h2>How to use the Event gateway</h2>
<p>To use an event gateway, you need to create a &#34;listener cfc&#34;. This is a cfc file with some functions, which are called when an event occurs.
</p>
<p>You can take the following cfcs as a starting point:
</p>
<ul>
<li>{Railo-web}/railo/gateway/railo/extension/gateway/DirectoryWatcherListener.cfc
</li>
<li>{Railo-web}/railo/gateway/railo/extension/gateway/MailWatcherListener.cfc
</li></ul>

<p>For the Directory watcher, the cfc must have 3 functions: one for each event (new, modified, deleted). The Mail watcher only has one action, and you therefor only need to have one function in your cfc.
</p>
<p>You can name these functions anything you like. Just be sure to use the same names when you create the Event gateway.
</p>

<p>At the moment, your Listener cfc must be somewhere inside the directory <i>{Railo-web}/railo/gateway/</i> for a gateway created in the web context (via the web admin, or &#60;cfadmin type=&#34;web&#34;&#62;), and <i>{Railo-install}/lib/railo-server/context/gateway/</i> for a gateway in the server context (created via the server admin, or &#60;cfadmin type=&#34;server&#34;&#62;).
</p>
<p>You might want to check this enhancement request for updates regarding this location requirement.
</p>
<a id="Some_considerations_on_creating_a_listener_cfc" name="Some_considerations_on_creating_a_listener_cfc"></a><h3>Some considerations on creating a listener cfc</h3>
<p>The CGI scope does not contain usefull data. For example, there is no &#34;CGI.http_host&#34;.
</p>
<p>Debugging can be a bit harder, because there is no Application.cfc/cfm loaded. In fact, since the Event gateway is just one continuously running thread, every iteration of the Event gateway uses the same already loaded listener cfc. If you make any changes to your code, then you will need to stop the gateway, and then restart it. This can be done via the web or server admin.
</p>
<a id="Installation" name="Installation"></a><h2>Installation</h2>
<p>After you created your Listener cfc, add it somewhere in the required directory mentioned before.
</p>
<p>Then, you can add your gateway instance by using the server/web admin.
</p>
<p>Don&#39;t forget to change the &#34;Listener CFC Path&#34; to the cfc file you just copied. The path has a dot notation, starting inside the &#34;gateway&#34; directory as mentioned before.
</p>
<a id="Example" name="Example"></a><h4>Example</h4>
<p>As an example, we will create a Directory listener Event gateway instance. The function of the listener is to copy new incoming files from a directory to a backup directory.
</p>
<p>The listener cfc is called &#34;BackupFilesListener.cfc&#34;.
</p>
<p>We will add this Event gateway into the server admin, because it&#39;s functionality is not specifically bound to a website.
</p>
<p>First, we create a new directory &#34;{Railo-install}/lib/railo-server/context/gateway/<b>backupFilesGateway/</b>&#34;, and then copy the CFC inside that directory.
</p>
<p>Next, we go to the Railo server admin, click on &#34;Event gateways (beta)&#34;, and add a Directory listener gateway instance:
<a class="internal" href="wiki/Image:contentimages/Railo-create-new-gateway-instance.png" ><img src="/contentimages/Railo-create-new-gateway-instance.png" class="location-none" />
</a>
</p>

<p>After we hit &#34;Create&#34;, we go to the settings page for this gateway instance. We will fill it in like this:
<a class="internal" href="wiki/Image:contentimages/Railo-event-gateway-settings.png" ><img src="/contentimages/Railo-event-gateway-settings.png" class="location-none" />
</a>
</p>
<p>Most of the settings should be self-explanatory. Some comments though...
</p>
<p>You can see there is no function name given for the &#34;Delete&#34; action. That&#39;s because this example &#34;file backup gateway&#34; does not need to handle file deletions.
</p>
<p>The <b>Listener CFC Path</b> must be entered using dot notation, starting from within the directory <i>{Railo-install}/lib/railo-server/context/gateway/</i>.
</p>
<p>The <b>Interval</b> and <b>Watch subdirectory</b> values should always get your full attention. Remember that the Directory watcher actually does a complete &#60;cfdirectory&#62; crawl on every Interval. So if the directory to check contains a lot of files (and subdirectories, if you checked <i>Watch subdirectory</i>), then the execution of the gateway instance might take some time. The current Interval setting of 10 seconds in this example could also be 100 or 600 seconds, if the files in the directory do not change often, or do not get deleted.
</p>
<p>The <b>function name</b> of the <i>Change</i> and <i>Add</i> action is the same; they are both called <i>onAdd</i>. It means there is a function onAdd available in BackupFilesListener.cfc. This function will be called on both occasions, which is okay for a functionality that only needs to copy a given file to a certain directory.
</p>
<a id="Debugging_your_gateway_implementation" name="Debugging_your_gateway_implementation"></a><h2>Debugging your gateway implementation</h2>
<p>First thing to do, is check the Railo logs. You can find these logs in the following directories:
</p>
<ul>
<li>{Railo-install}/lib/railo-server/context/logs/
</li>
<li>{Railo-web}/railo/logs/
</li></ul>

<p>You can also view the logs in your web/server admin, by installing the <a class="externallink" href="http://www.railodeveloper.com/post.cfm/railo-admin-log-analyzer" rel="nofollow" title="http://www.railodeveloper.com/post.cfm/railo-admin-log-analyzer">Log Analyzer plugin</a>.
</p>
<p>Also, make sure that you wrap your Listener function code inside try-catch blocks, and do something within the catch block. For example:
</p><pre class="code">
<strong><span style="color:#7F0055; font-weight: bold; ">&#60;cffunction</span></strong> name=<span style="color:#2A00FF; ">&#34;onAdd&#34;</span> access=<span style="color:#2A00FF; ">&#34;public&#34;</span> returntype=<span style="color:#2A00FF; ">&#34;void&#34;</span> output=<span style="color:#2A00FF; ">&#34;no&#34;</span><span style="color:#7F0055; font-weight: bold; ">&#62;</span>
	<strong><span style="color:#7F0055; font-weight: bold; ">&#60;cfargument</span></strong> name=<span style="color:#2A00FF; ">&#34;fileDetails&#34;</span> type=<span style="color:#2A00FF; ">&#34;struct&#34;</span> required=<span style="color:#2A00FF; ">&#34;yes&#34;</span> <span style="color:#7F0055; font-weight: bold; ">/&#62;</span>
	<strong><span style="color:#7F0055; font-weight: bold; ">&#60;cftry&#62;</span></strong>
		<span style="color:#3F7F5F; ">&#60;---  do your file handling here, for example copy it: ---&#62;</span>
		<strong><span style="color:#7F0055; font-weight: bold; ">&#60;cffile</span></strong> action=<span style="color:#2A00FF; ">&#34;copy&#34;</span> source=<span style="color:#2A00FF; ">&#34;#fileDetails.directory##server.separator.file##fileDetails.name#&#34;</span>
			destination=<span style="color:#2A00FF; ">&#34;C:/backupfiles/&#34;</span> <span style="color:#7F0055; font-weight: bold; ">/&#62;</span>
		<strong><span style="color:#7F0055; font-weight: bold; ">&#60;cfcatch&#62;</span></strong>
			<strong><span style="color:#7F0055; font-weight: bold; ">&#60;cflog</span></strong> log=<span style="color:#2A00FF; ">&#34;DirectoryWatcher-errors&#34;</span> type=<span style="color:#2A00FF; ">&#34;error&#34;</span> text=<span style="color:#2A00FF; ">&#34;Function onChange: #cfcatch.message# #cfcatch.detail#&#34;</span> <span style="color:#7F0055; font-weight: bold; ">/&#62;</span>
		<strong><span style="color:#7F0055; font-weight: bold; ">&#60;/cfcatch&#62;</span></strong>
	<strong><span style="color:#7F0055; font-weight: bold; ">&#60;/cftry&#62;</span></strong>
<strong><span style="color:#7F0055; font-weight: bold; ">&#60;/cffunction&#62;</span></strong>
</pre>

<p>If you do not add these try-catch blocks, and anything goes wrong, it will be much harder to find out if anything went wrong! For example, the above code would crash if a file with the same name already exists in the directory &#34;C:\backupfiles\&#34;.
</p>
<p>It might be even wiser to just email the complete error dump, so you will be semi-instantly notified of any errors.
</p> 
<a id="Using_cfadmin_with_Event_gateways" name="Using_cfadmin_with_Event_gateways"></a><h2>Using cfadmin with Event gateways</h2>
<p>Instead of using the server/web admin, you can also use Railo&#39;s &#60;cfadmin&#62; tag.
</p>
<a id="Add_or_update_a_gateway_instance:" name="Add_or_update_a_gateway_instance:"></a><h4>Add or update a gateway instance:</h4><pre class="code">
<strong><span style="color:#7F0055; font-weight: bold; ">&#60;cfadmin</span></strong> action=<span style="color:#2A00FF; ">&#34;updateGatewayEntry&#34;</span> type=<span style="color:#2A00FF; ">&#34;server&#34;</span> password=<span style="color:#2A00FF; ">&#34;server-admin-password&#34;</span>
	startupMode=<span style="color:#2A00FF; ">&#34;automatic&#34;</span>
	id=<span style="color:#2A00FF; ">&#34;copyIncomingFiles&#34;</span>
	class=<span style="color:#2A00FF; ">&#34;&#34;</span>
	cfcpath=<span style="color:#2A00FF; ">&#34;railo.extension.gateway.DirectoryWatcher&#34;</span>
	listenerCfcPath=<span style="color:#2A00FF; ">&#34;backupFilesGateway.BackupFilesListener&#34;</span>
	custom=<span style="color:#2A00FF; ">&#39;#{
		directory=&#34;/ftp-root/incoming/&#34;
		, recurse=true
		, interval=10000
		, extensions=&#34;*&#34;
		, changeFunction=&#34;onAdd&#34;
		, addFunction=&#34;onAdd&#34;
		, deleteFunction=&#34;&#34;
	}#&#39;</span>
	readOnly=<span style="color:#7F0055; font-weight: bold; ">false</span>
<span style="color:#7F0055; font-weight: bold; ">/&#62;</span>
</pre>

<a id="Remove_a_gateway_instance:" name="Remove_a_gateway_instance:"></a><h4>Remove a gateway instance:</h4><pre class="code">
<strong><span style="color:#7F0055; font-weight: bold; ">&#60;cfadmin</span></strong> action=<span style="color:#2A00FF; ">&#34;removeGatewayEntry&#34;</span> type=<span style="color:#2A00FF; ">&#34;server&#34;</span> password=<span style="color:#2A00FF; ">&#34;server-admin-password&#34;</span>
	id=<span style="color:#2A00FF; ">&#34;copyIncomingFiles&#34;</span> <span style="color:#7F0055; font-weight: bold; ">/&#62;</span>
</pre>

<a id="Create_your_own_Event_Gateway_type" name="Create_your_own_Event_Gateway_type"></a><h2>Create your own Event Gateway type</h2>
<p><a href="https://github.com/getrailo/railo/wiki/Create-your-own-Event-Gateway-type">Read more</a></p></p>