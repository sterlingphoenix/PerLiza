# PERLiza
An ELIZA "emulator".

PERLiza uses libchatbot-eliza-perl which can be installed (on Ubuntu, at least) using

`sudo apt-get install libchatbot-eliza-perl`

It also draws inspiration from [eliza-ctss](https://github.com/rupertl/eliza-ctss) which is a fantastic project that emulates the original ELIZA on an emulated version of the original hardware it ran on. PERLiza uses the output and styling I found using that project.

PERLiza was meant to run at the University of Minnesota's AI Maker Space (will it? Who knows!) to show how far we've come. As such it disables suspend via Ctrl-Z. It is also meant to just run in a loop, so if it is ever exited, it will just restart (this is done via shell script, not in the program itself... though I guess I can TODO that). 
