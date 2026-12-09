#!/usr/bin/perl

use strict;
use warnings;

=pod

=cut

my(@stack);
my(%operation) = (
	"+" => sub { return push(@stack, pop(@stack) + pop(@stack)); },
	"*" => sub { return push(@stack, pop(@stack) * pop(@stack)); },
	"=" => sub { return print(pop(@stack), "\n"); },
	"c" => sub { return pop(@stack); },
);
while (my($line) = <>) {
	chomp $line;
	if (exists($operation{$line})) {
		$operation{$line}->();
	} else {
		push(@stack, $line);
	}
}
