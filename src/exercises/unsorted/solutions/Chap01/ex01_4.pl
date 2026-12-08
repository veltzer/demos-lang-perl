#!/usr/bin/perl

# Exercise 1.4

=pod

=cut

use strict;
use warnings;

# Read from standard input and write to standard output

my($line) = <>;
while ($line ne "") {
	print($line);
	$line = <>;
}
