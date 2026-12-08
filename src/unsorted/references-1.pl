#!/usr/bin/perl

use strict;
use warnings;

=pod

=cut

my(@a) = (1, 2);
my(@b) = (3, 4);

swap(\@a, \@b);

print "[@a], [@b]\n";

# The readable version
sub swap
{
	my ($p1, $p2) = @_;
	my @temp = @$p1;
	@$p1 = @$p2;
	return @$p2 = @temp;
}

# The less-readable version
sub swap2
{
	my($first, $second) = @_;
	my @temp = @{ $first };
	@{ $first } = @{ $second };
	return @{ $second } = @temp;
}

# both of these versions a bit slow since they create a temp array.
# its better to iterate and swap each entry seperately.
