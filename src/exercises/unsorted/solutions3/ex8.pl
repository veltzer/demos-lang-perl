#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;
use Carp qw(croak);

my(%hash);
open(my $fh, "<", "/etc/passwd") || croak("unable to open /etc/passwd: $!");
while (<$fh>) {
	chop;
	my(@vals) = split(":");
	print "@vals\n";
	my($key) = shift(@vals);
	$hash{$key}=\@vals;
}
close($fh);

foreach (keys(%hash)) {
	print "$_ -> @{$hash{$_}}\n";
}
