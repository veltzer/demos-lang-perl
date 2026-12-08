#!/usr/bin/perl

use strict;
use warnings;

=pod

=cut

my($min, $max, $avg) = calc(@ARGV);

print "Min: $min, Max: $max, Avg: $avg\n";
sub calc
{
	my(@numbers) = @_;
	my ($min, $max, $sum) = ($numbers[0], $numbers[0]);
	
	return if (@numbers == 0);
	
	foreach my $i (@numbers) {
		$sum += $i;
		$min = $i if ($i < $min);
		$max = $i if ($i > $max);
	}
	return ($min, $max, $sum / @numbers);	
}
