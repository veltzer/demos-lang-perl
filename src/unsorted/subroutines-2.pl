#!/usr/bin/perl

use strict;
use warnings;

=pod

=cut

my $x = 1;
my $y = 2;

swap($x, $y);

print "$x $y\n";

# teaching: swapping through @_ changes the caller's variables, which is the lesson
sub swap  ## no critic (Subroutines::RequireArgUnpacking)
{
	return @_[0, 1] = @_[1, 0];
}
