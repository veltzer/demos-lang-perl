#!/usr/bin/perl

use strict;
use warnings;

=pod

=cut

my $x = 1;
my $y = 2;

swap($x, $y);

print "$x $y\n";

sub swap
{
	@_[0, 1] = @_[1, 0];
}
