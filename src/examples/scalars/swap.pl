#!/usr/bin/perl

use strict;
use warnings;

=pod

=cut

my $x=1;
my $y=2;

print "x is $x, y is $y\n";

($x, $y)=($y, $x);

print "x is $x, y is $y\n";
