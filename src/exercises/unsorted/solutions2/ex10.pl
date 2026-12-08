#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;

sub msum {
	my($m1, $m2)=@_;
	my $i;
	my $j;
	my @res;
	for ($i=0; $i<$#{$m1}; ++$i) {
		for ($j=0; $j<$#{$m1->[$i]}; ++$j) {
			$res[$i][$j] = $m1->[$i][$j] + $m2->[$i][$j];
		}
	}
	return \@res;
}


my($m1) = [ [1,2,3], [4,5,6], [7,8,9] ];
my($m2) = [ [9,8,7], [6,5,4], [3,2,1] ];
my($m3) = msum($m1, $m2);
print "@{$m3->[0]}\n" ;
print "@{$m3->[1]}\n" ;
print "@{$m3->[2]}\n" ;



