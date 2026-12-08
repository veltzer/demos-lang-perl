#!/usr/bin/perl

=pod

This script shows the various ways in which you can swap the
values of two variables in perl.

=cut

use strict;
use warnings;

sub swap_numbers {
	my($x,$y)=@_;
	return($y,$x);
}

my($x)=5;
my($y)=6;

print "x is $x\n";
print "y is $y\n";

($x,$y)=swap_numbers($x,$y);

print "x is $x\n";
print "y is $y\n";

($x, $y)=($y, $x);

print "x is $x\n";
print "y is $y\n";
