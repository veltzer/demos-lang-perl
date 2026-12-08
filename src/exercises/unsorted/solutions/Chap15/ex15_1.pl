#!/usr/bin/perl

# Exercise 15.1

=pod

=cut

use strict;
use warnings;

# Create subroutines in two different packages,
# one of which returns a string in upper case,
# the other which returns a string in lower case.

package upper;

sub printstr {
	return sprintf("%s", "\U$_[0]\E");
}

# teaching: the exercise is to write subroutines in two packages of one file
package lower;  ## no critic (Modules::ProhibitMultiplePackages)

sub printstr {
	return sprintf("%s", "\L$_[0]\E");
}

# teaching: back to the main package, in the same file
package main;  ## no critic (Modules::ProhibitMultiplePackages)
my($str) = join(" ", @ARGV);

print("$str\n");
print(&upper::printstr($str), "\n");
print(&lower::printstr($str), "\n");



