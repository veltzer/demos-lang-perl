#!/usr/bin/perl

# Exercise 14.3

=pod

=cut

use strict;
use warnings;

# Process data file using hash references

my(%table);
while (my($line) = <>) {
	chomp($line);
	my($acct, $name, $ssn, $bal) = split(/,\s+/x, $line);
	$table{$acct} = [$name, $ssn, $bal];
}

for my $acctno (sort keys(%table)) {
	print($acctno, ": ",
		&getname($acctno, \%table), " ",
		&getssn( $acctno, \%table), " ",
		&getbal( $acctno, \%table), "\n");
}

sub getname {
	my($acctno, $tabref) = @_;
	return $tabref->{$acctno}[0];
}

sub getssn {
	my($acctno, $tabref) = @_;
	return $tabref->{$acctno}[1];
}

sub getbal {
	my($acctno, $tabref) = @_;
	return $tabref->{$acctno}[2];
}
