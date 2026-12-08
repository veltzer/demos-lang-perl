#!/usr/bin/perl

=pod

This example shows how to work with the terminal in perl.

You may need to do 'stty sane' if this program terminates untimely.

=cut

use strict;
use warnings;

use IO::Handle;

STDIN->autoflush(1);

system "stty -echo -icanon eol \001"; # char at a time, no echo

my $c=1;
while(ord($c)!=4) {
	$c=getc(STDIN);
	print($c);
	#print ("-$c",ord($c));
}
