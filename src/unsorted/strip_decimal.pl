#!/usr/bin/perl

use strict;
use warnings;

=pod

=cut

my($str);
chomp($str = <>);

while (chop($str) ne "." && $str ne "") {}

print $str, "\n";
