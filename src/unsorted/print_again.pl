#!/usr/bin/perl

use strict;
use warnings;
use Carp qw(croak);

=pod

=cut

my($counter)=0;
while(1) {
	print("reading the file for the [$counter] time...\n");
	open(my $fh, '<', 'data.txt') || croak("bummer!");
	while(my($line)=<$fh>) {
		print $line;
	}
	close($fh);
	$counter++;
	sleep 2;
}
