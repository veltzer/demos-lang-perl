#!/usr/bin/perl

# Exercise 8.1

=pod

=cut

use strict;
use warnings;

# Mimic the egrep utility

#$pattern = $ARGV[0];
my($pattern) = shift(@ARGV);

while (my($line) = <>) {
	if ($line =~ /(?-x:$pattern)/x) {
		print($line);
	}
}
