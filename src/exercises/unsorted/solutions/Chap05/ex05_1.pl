#!/usr/bin/perl

# Exercise 5.1

=pod

=cut

use strict;
use warnings;

# Print out a file in upper or lower case

# Take the option off the command line, so that <> reads only files
my($option) = @ARGV && $ARGV[0] =~ /^-/x ? shift(@ARGV) : undef;

# Get the input, from the files named or from standard input
my(@file) = <>;

# Check for options
if (!defined($option)) {
	print(@file);
}
elsif ($option eq "-l") {
	print("found -l\n");
	foreach my $line (@file) {
		print("\L$line\E");
	}
}
elsif ($option eq "-u") {
	print("found -u\n");
	foreach my $line (@file) {
		print("\U$line\E");
	}
}
else {
	die("Unknown option: $option\n");
}
