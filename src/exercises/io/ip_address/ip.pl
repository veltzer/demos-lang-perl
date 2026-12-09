#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;
use Carp qw(croak);

open(my $ph, "-|", "ifconfig") || croak("unable to run ifconfig: $!");
my @lines=<$ph>;
close($ph);
foreach my $line (@lines) {
	my $pos=index($line, 'inet addr:');
	if($pos!=-1) {
		my @sp=split /\s+/x,$line;
		#print join(',', @sp)."\n";
		my $fip=$sp[2];
		my $ip=substr($fip, 5);
		print $ip."\n";
	}
}
