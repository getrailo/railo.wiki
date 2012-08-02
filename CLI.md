## Railo Command Line Interface (CLI) - BETA

The Railo CLI allows you to run your CFML in an operating system context-- that is, from
your command line, without having to start a servlet container first!

Integration at this level of the OS is pretty new to CFML, and we're trying to 
learn from what has come before us in this area (Perl, Python, Ruby, etc.), by
repeating things that work well and avoiding potential pitfalls.

Right now, at the beginning, we would like to lay a solid foundation for the future.

To this end, feel free to hop into the user group and join the conversation!

### Download

The CLI is currently available for Windows (win32 version), Linux and OS X (bin version).

http://cfmlprojects.org/artifacts/org/getrailo/railo.cli/0.1.1/

There are RPM and DEB packages for Linux, as well as a platform neutral Jar.

(The DEB/RPM packages put the CLI @ /usr/bin/railo)

It is available with or without a JRE, and there is an experimental
"CLI Express" version, which uses the CLI in "server" mode to run an instance
of Railo. 

http://cfmlprojects.org/artifacts/org/getrailo/railo.cli.jre/0.1.1/

http://cfmlprojects.org/artifacts/org/getrailo/railo.cli.express/0.1.1/

### Installation

Call railo or railo.exe (depending on OS) directly, or put it somewhere in your
system path, or modify your system path to include the executable's location. 

The current incarnation of the CLI contains the libs needed to run Railo, and
expands them into $HOME/.railo (if they're not there), which is also where it
stores configuration data (datasources, etc.).

The first run might take a few seconds to start up, but after that it's faster.

### Updating

If you download a new version of the CLI, replace the old executable (or install
the new rpm/deb), and then update the resources in $HOME/.railo by running 

```
railo -update
```

Using $HOME/.railo allows users relying on the CLI to update their own configurations
and libs when they are ready to, even after the system CLI executable has been
updated, and avoids potential library conflicts which would occur if all users
were sharing the same resource.  Which is good, but makes upgrading all users at once,
if you prefer that route, more difficult.

Installing and updating will probably change, as the discussion/experimentation evolves. 

## Usage

To run a file:
```
railo supercool.cfm
```
Or (does not need cfm/cfc suffix):
```
railo foo
```

Pass in variables (available in the URL scope currently)
```
railo awesome.cfm param1=5&param2=susi
```

The current directory is the "root", so any files generated, etc. will be relative
to the directory you executed the CLI in.

#### *NIX

*Ubuntu, CentOS6, FreeBSD and OS X have been tested*

If you install the RPM or DEB on linux (or copy the bin to /usr/bin/railo manually, 
as you would for OS X), you can leverage /usr/bin/env to write scripts like this:

mindblown.sh:
```xml
#!/usr/bin/env railo
<cfoutput>#now()#</cfoutput>
```
$chmod +x mindblown.sh

$./blowmind.sh
```xml
#!/usr/bin/env railo
{ts '2012-08-01 15:25:15'}
```
As you can see we still need to figure out a way to "eat" the #!/usr/bin/env 
line, but it's pretty awesome anyway.


### Interactive Shell / REPL

There is an initial stab at an interactive shell, or REPL (Read-Eval-Print-Loop) as well.

Eventually we will probably embed it into the CLI itself, but for now it should 
be in the zip, and the sources are available here at the moment:

https://github.com/denuno/railo-build/blob/master/build/resource/cli/shell.cfm

Eventually the CLI will have its own project space however.

To run the shell
```
./railo shell.cfm
```

### Server mode

You can also run the CLI in "server" mode to keep it resident.

Start the server (webroot is current dir):
```
./railo -server
```

To stop it:
```
./railo -server -stop
```

There is also a taskbar to control the server process if you are using a windowing system (top right for Linux/OS X, bottom right for Windows)