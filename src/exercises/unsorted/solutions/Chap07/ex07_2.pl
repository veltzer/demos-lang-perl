#!/usr/bin/perl

# Exercise 7.2

=pod

=cut

use strict;
use warnings;
use Carp qw(croak);

# Print access permissions for a directory

push(@ARGV, ".") unless (@ARGV); # Current directory is default
die("$ARGV[0] is not a directory\n") unless (-d $ARGV[0]);

# Open a pipe for input
open(my $fh, "-|", "ls -a $ARGV[0]") || croak("unable to run ls on $ARGV[0]: $!");
my(@files) = <$fh>;
close($fh);

# Read the list of files and list permissions for the process owner
foreach my $file (@files) {
	chomp($file);
	print("$file\t");
	print("read") if ( -r "$ARGV[0]/$file");
	print(" write") if ( -w "$ARGV[0]/$file");
	print(" execute") if ( -x "$ARGV[0]/$file");
	print("\n");
}
