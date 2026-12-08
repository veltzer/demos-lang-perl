#!/usr/bin/perl

=pod

This code uses the package Swap to swap two integers.

=cut

use strict;
use warnings;

use Data::Swap;

my($x)=5;
my($y)=6;
($x,$y)=Swap::swap_numbers($x,$y);

print "x is $x\n";
print "y is $y\n";
