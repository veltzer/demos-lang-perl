#!/usr/bin/perl

=pod

This script trims all lines in files given to it to 5 characters 

=cut

use strict;
use warnings;
use Carp qw(croak);

=pod

my($line);
while($line=<>) {
	chomp($line);
	print substr($line,0,5)."\n";
}

=cut

if(@ARGV>0) {
	foreach my $file (@ARGV) {
		open(my $fh, "<", $file) || croak("huh!?!");
		while(my $line=<$fh>) {
			chomp($line);
			print substr($line,0,5)."\n";
		}
		close($fh) || croak("duh!?!");
	}
} else {
	while(my $line=<>) {
		chomp($line);
		print substr($line,0,5)."\n";
	}
}
