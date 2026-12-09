#!/usr/bin/perl

use strict;
use warnings;
use Carp qw(croak);

=pod

=cut

my $fh;
open($fh, "|", 'ls -l /etc | wc -l |') || croak("problem with open [$!]");

my @lines=<$fh>;
chomp(@lines);
close($fh) || croak("problem with close [$!]");

print "lines is @lines\n";
