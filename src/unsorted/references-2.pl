#!/usr/bin/perl

use strict;
use warnings;

=pod

=cut

my($mat1) = [[1, 2], [3, 4]];
my($mat2) = [[5, 6], [7, 8]];

my($mat3) = add_mat($mat1, $mat2);

print_mat($mat3);

sub add_mat
{
	my ($first_mat, $second_mat) = @_;
	my $sum;
	
	for (my $i = 0; $i < @$first_mat; $i++) {
		for (my $j = 0; $j < @{ $first_mat->[$i] }; $j++) {
			$sum->[$i][$j] = $first_mat->[$i][$j] + $second_mat->[$i][$j];
		}
	}
	return $sum
}

sub print_mat
{
	my $mat = shift;
	for (my $i = 0; $i < @$mat; $i++) {
		print join(" ", @{ $mat->[$i] }), "\n";
	}
	return;
}
