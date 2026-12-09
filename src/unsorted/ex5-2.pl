#!/usr/bin/perl

use strict;
use warnings;

=pod

=cut

my(@counters, $index);
$counters[$index++] = 0 while ($index < 10);

while (my($line) = <>) {
	chomp $line;
	foreach my $digit (split("", $line)) {
		$counters[$digit]++;
	}
}

for (my($i) = 0; $i < 10; $i++) {
	print "$i: $counters[$i]\n";
}
