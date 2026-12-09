#!/usr/bin/perl

=pod

This script implements an RPM calculator with an arbitrary
length stack

=cut

use strict;
use warnings;

my(@numbers);
my(%operation) = (
	"+" => sub {
		my($result)=0;
		for(my($i)=0;$i<@numbers;$i++) {
			$result+=$numbers[$i];
		}
		return $result;
	},
	"-" => sub {
		my($result)=$numbers[0];
		for(my($i)=1;$i<@numbers;$i++) {
			$result-=$numbers[$i];
		}
		return $result;
	},
	"*" => sub {
		my($result)=1;
		for(my($i)=0;$i<@numbers;$i++) {
			$result*=$numbers[$i];
		}
		return $result;
	},
	"/" => sub {
		my($result)=$numbers[0];
		for(my($i)=1;$i<@numbers;$i++) {
			$result/=$numbers[$i];
		}
		return $result;
	},
);
my($line);
while($line=<>) {
	chomp($line);
	if(exists($operation{$line})) {
		@numbers=($operation{$line}->());
	}
	else {
		push(@numbers,$line);
	}
}
print "Result is @numbers\n";
