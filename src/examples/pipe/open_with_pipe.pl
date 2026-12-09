#!/usr/bin/perl

use strict;
use warnings;
use Carp qw(croak);
use diagnostics;

=pod

=cut

my $fh;
open($fh, "|-", "bc") || croak("problem with open [$!]");

for(my($i)=0;$i<10;$i++) {
	print $fh "$i+$i\n";
}
close($fh) || croak("problem with close [$!]");
