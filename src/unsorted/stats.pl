#!/usr/bin/perl

=pod

Print statistics about an array in a function

=cut

use strict;
use warnings;

sub stats {
	my(@numbers)=@_;
	my($sum)=0;
	my($smallest)=$numbers[0];
	my($biggest)=$numbers[0];
	foreach my $number (@numbers) {
		$sum+=$number;
		if($number<$smallest) {
			$smallest=$number;
		}
		if($number>$biggest) {
			$biggest=$number;
		}
	}
	return($biggest,$smallest,$sum/@numbers);
}

my($biggest,$smallest,$average)=stats(5,6,7,8);
print "biggest is $biggest\n";
print "smallest is $smallest\n";
print "average is $average\n";
