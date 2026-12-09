#!/usr/bin/perl

=pod

This script implements an RPM calculator with a 2 slot stack

=cut

use strict;
use warnings;

my($one,$two);
my(%operation) = (
	"+" => sub { return $_[0]+$_[1]; },
	"-" => sub { return $_[0]-$_[1]; },
	"*" => sub { return $_[0]*$_[1]; },
	"/" => sub { return $_[0]/$_[1]; },
);
my($line);
while($line=<>) {
	chomp($line);
	if(exists($operation{$line})) {
		$one=$operation{$line}->($one,$two);
		$two=undef;
	}
	elsif(defined($one)) {
		$two=$line;
	}
	else {
		$one=$line;
	}
}
print "Result is $one\n";
