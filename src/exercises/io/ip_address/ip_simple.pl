#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;
use Carp qw(croak);

open(my $ph, "-|", "ifconfig") || croak("something went wrong with running ifconfig...");
my @lines=<$ph>;
close($ph);
if($?!=0) {
	croak("something went wrong with running ifconfig...");
}
foreach my $line (@lines) {
	my $pos=index($line, 'inet addr:');
	if($pos!=-1) {
		my $startpos=$pos+10;
		my $endpos=index($line, ' ', $startpos);
		my $ip=substr($line, $startpos, $endpos-$startpos);
		print "[$ip]\n";
	}
}
