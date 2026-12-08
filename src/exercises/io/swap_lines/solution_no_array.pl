#!/usr/bin/perl

=pod

This script swap even and odd lines in STDIN and prints
them out to STDOUT in a way appropriate to be used
in a pipe (no array).

=cut

use strict;
use warnings;

my($line,$other_line);
while(!eof(STDIN)) {
	$line=<>;
	if(!eof(STDIN)) {
		$other_line=<>;
		print $other_line;
	}
	print $line;
}
