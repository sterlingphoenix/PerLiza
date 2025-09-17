#!/usr/bin/env perl
use strict;
use Time::HiRes qw(usleep);
use Chatbot::Eliza;

my $userinput;
my $reply;
my $chatbot;
my $text;
my $bps = 600;

# Disable Ctrl-Z
$SIG{TSTP} = \&HAL; 
# Trap Ctrl-C so it fixes the terminal.
$SIG{INT} = \&TidyQuit;

# Make everything uppercase.
system ('stty olcuc');

# Initialise chatbot and tell it to use memory. I think.
$chatbot = new Chatbot::Eliza 'ELIZA';
$chatbot->memory_on(100);

# seed the random number generator
srand( time ^ ($$ + ($$ << 15)) );

# This text is the initialisation of the original ELIZA program.
SlowPrint(<<'EOF');
MIT8C0: 1 USER AT 02/01/25  921.5, MAX = 30
READY.

login sysdev
W 921.6
Password
 M1416     6 LOGGED IN  02/01/25  921.6 FROM 700000
 HOME FILE DIRECTORY IS M1416 SYSDEV

THIS IS A RECONSTRUCTED CTSS SYSTEM.
VERSION: 1.0.8
BUILT: 01/25/25 1053.0

 CTSS BEING USED IS: MIT8C0
R .033+.000

r eliza
W 1916.6
EXECUTION.
WHICH SCRIPT DO YOU WISH TO PLAY
100
EOF

usleep(1000000);

SlowPrint("\nHOW DO YOU DO . I AM THE DOCTOR . PLEASE SIT DOWN AT THE TYPEWRITER AND TELL ME YOUR PROBLEM .\n");
#Think();

# Main loop.
for (;;) {
    SlowPrint("\nINPUT\n");

    chomp($userinput=<STDIN>);

    if ($chatbot->_testquit($userinput) ) { 
        TidyQuit();
    }
    $reply=uc($chatbot->transform($userinput, 1));

    #Think();
    SlowPrint("\n$reply\n");
}

# Quit in a tidy way, restoring terminal settings.
sub TidyQuit
{
    #Think();
    SlowPrint("\nGOODBYE\n\n");
    system('stty sane');
    system('stty erase ^?');
    exit(0);
}

# Suppress Ctrl-Z
sub HAL
{
    SlowPrint("\nI can't let you do that, dave.\n");
    SlowPrint("INPUT\n");
}

# Emulate a slow terminal.
sub SlowPrint
{
    ($text) = @_;
    my $cps = $bps/10;
    my $delay = 1000000 / $cps;
    foreach my $char (split //, $text) {
        print $char;
        $|=1;
        if ($char eq "\n") {
	    Think();
        } else {
            usleep($delay);
        }
    }
}

# Do a random 0.6-1.7 second delay to simulate the computer "thinking".
sub Think
{
    my $min=0.6;
    my $max=1.7;
    my $range=$max-$min;
    my $shortdelay=$min+rand($range);
    usleep($shortdelay*1000000);
}
