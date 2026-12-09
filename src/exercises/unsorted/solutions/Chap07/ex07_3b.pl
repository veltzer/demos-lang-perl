#!/usr/bin/perl

# Exercise 7.3b

=pod

=cut

use strict;
use warnings;

# Replace a specified record in a data file
# There are 10 characters per record with no record separators

(@ARGV == 3) || die("Usage: $0 recno record filename\n");

# Make sure the record is no longer than 10 characters
my(@chars) = split(//, $ARGV[1]);

# If the record is shorter than 10 characters, pad it with blanks
while (@chars < 10) {
	$chars[@chars] = " ";
}
my($new_record) = join("", @chars[0..9]);

# Open the file
open(my $fh, "+<", $ARGV[2]) || die("Cannot open file $ARGV[2]\n");

# Seek to the beginning of the record
seek($fh, 10*($ARGV[0] - 1), 0) ||
	die("Unable to seek to record $ARGV[0]\n");

# Replace the record
print $fh ($new_record);

close($fh);
