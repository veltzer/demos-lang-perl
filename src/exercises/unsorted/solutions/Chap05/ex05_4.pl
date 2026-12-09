#!/usr/bin/perl

# Exercise 5.4

=pod

=cut

use strict;
use warnings;

# Reverse Polish Notation calculator

print("RPN Calculator\n");

my(@stack);
my(%operation) = (
	"*" => sub { return push(@stack, pop(@stack) * pop(@stack)); },
	"/" => sub { return push(@stack, 1 / pop(@stack) * pop(@stack)); },
	"+" => sub { return push(@stack, pop(@stack) + pop(@stack)); },
	"-" => sub { return push(@stack, -(pop(@stack)) + pop(@stack)); },
	"=" => sub { return print(pop(@stack), "\n"); },
	"c" => sub { return pop(@stack); },
);
while (1) {
	print("> ");
	my($in) = <>;
	chop($in);
	last if ($in eq "x");
	if (exists($operation{$in})) {
		$operation{$in}->();
	} else {
		push(@stack, $in);
	}
}
