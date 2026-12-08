#!/usr/bin/perl

=pod

An example of using references in perl.

=cut

use strict;
use warnings;

my($x)=7;
my($p)=\$x;
print "p is $p\n";
print "p is pointing to value $$p\n";
$x=9;
print "p is $p\n";
print "p is pointing to value $$p\n";
