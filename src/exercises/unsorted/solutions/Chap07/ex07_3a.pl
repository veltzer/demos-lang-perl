#!/usr/bin/perl

# Exercise 7.3a

=pod

=cut

use strict;
use warnings;
use Carp qw(croak);

# Read a specified record from a data file
# There are 10 characters per record with no record separators

(@ARGV == 2) || die("Usage: $0 recno filename\n");

my($record_data);

# Open the file
open(my $fh, "<", $ARGV[1]) || croak ("Unable to open $ARGV[1]: ");

# Seek to the beginning of the record
seek($fh, 10*($ARGV[0] - 1), 0) ||
	die("Unable to seek to record $ARGV[0]\n");

# Read the record
read($fh, $record_data, 10);

close($fh);

# Print the record
print ("$record_data\n");
