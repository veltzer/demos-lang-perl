#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;
use Carp qw(croak);

my %phonebook;

sub read_phonebook {
	open(my $fh,"<","phonebook.txt") || croak("problem with open [$!]");
	while(<$fh>) {
		chomp;
		my($name,$phone)=split ',';
		$phonebook{$name}=$phone;
	}
	return close($fh) || croak("problem with close [$!]");
}

sub print_phonebook {
	print "This is the phonebook\n";
	print '-' x 40;
	print "\n";
	while(my($name,$phone)=each(%phonebook)) {
		print "name is $name\n";
		print "phone is $phone\n";
	}
	return;
}

read_phonebook;
print_phonebook;
