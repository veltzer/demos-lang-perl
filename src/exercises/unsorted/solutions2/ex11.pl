#!/usr/bin/perl

use strict;
use warnings;
use Carp qw(croak);

=pod

=cut

open (my $fh, "<", "/etc/passwd") || croak "error";

my(%p);
while(<$fh>) {
	my(@line) = split(":");
	my($login) = shift @line;
	$p{$login} = \@line;
}
close ($fh);

#print %p;
foreach my $login (keys %p) {
	my(@l) = @{$p{$login}};
	print "$login\t@l\n";
}
