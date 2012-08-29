Although [Tuckey UrlRewriteFilter](http://tuckey.org/urlrewrite/) is a popular and flexible way to rewrite URLs, it is possible to do URL rewriting with a standard Jetty distribution - this article explains the steps required to get this going.

1. First, make sure you have the `jetty-rewrite-[version].jar` in your {jetty}/lib directory. This file should be present whether you have Railo Express or a standalone version of Jetty.

2. Locate your `start.ini` (most likely in root Jetty directory) and open it with your preferred text editor. Then find the "Start classpath OPTIONS" section and add `rewrite` to the list. For example: `OPTIONS=Server,jsp,jmx,resources,websocket,ext,plus,rewrite`

3. Below this should be the "Configuration files" section. Inside this, uncomment the line for `etc/jetty-rewrite.xml` (or add it if it's missing).

4. The etc/jetty-rewrite.xml file is where the handler is configured and rules are setup. <p>The existing etc/jetty-rewrite.xml contains an assortment of samples, and there is some [limited documentation](http://wiki.eclipse.org/Jetty/Feature/Rewrite_Handler) on the Jetty site to explain these.</p><p>For a simpler example, see the section "Sample jetty-rewrite.xml" below.</p>

5. Once you have configured your start.ini and jetty-rewrite.xml appropriately, restart jetty. <p>If you have any syntax errors in your XML file, it will stall immediately - if Jetty launches but your rewrite does not work, the issue is likely with your rule's pattern matching.</p>

**Note:** There is a bug in previous versions of Jetty which prevented replacements containing query strings from working. If you wish to use query strings (such as in the example above), you should make sure you are on Jetty v8.1.5 or newer.

<br/>

### Sample jetty-rewrite.xml ###

Here's a simple example file which can be used to convert `/section/item` into `/index.cfm?action=section.item`

	<?xml version="1.0"?>
	<!DOCTYPE Configure PUBLIC "-//Jetty//Configure//EN" "http://www.eclipse.org/jetty/configure.dtd">
	<Configure id="Server" class="org.eclipse.jetty.server.Server">

		<Get id="oldhandler" name="handler"/>

		<Set name="handler">
			<New id="Rewrite" class="org.eclipse.jetty.rewrite.handler.RewriteHandler">
				<Set name="handler"><Ref id="oldhandler"/></Set>
				<Set name="rewriteRequestURI">true</Set>
				<Set name="rewritePathInfo">false</Set>
				<Set name="originalPathAttribute">requestedPath</Set>

				<Call name="addRule">
					<Arg>
						<New class="org.eclipse.jetty.rewrite.handler.RewriteRegexRule">
							<Set name="regex">/(?!index\.cfm|favicon\.ico|ui)(\w+)[.:/]([\w-]+)</Set>
							<Set name="replacement">/index.cfm?action=$1.$2</Set>
							<Set name="terminating">true</Set>
						</New>
					</Arg>
				</Call>

			</New>
		</Set>

	</Configure>