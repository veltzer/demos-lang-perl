#!/usr/bin/perl

# Exercise 3.2 - Greet a list of people

=pod

=cut

use strict;
use warnings;

# Use a ":" as a name and language code separator

foreach my $name ("John:1", "Duncan:2", "Hector:3", "Rene:4", "Nobody:5") {

	# Get the language code
	my($code) = chop($name);

	# Throw away the separator
	chop($name);

	# Greet the person according to language code
	my(%greeting) = (1 => "Hello", 2 => "G'day", 3 => "Buenos dias", 4 => "Bonjour");
	if (exists($greeting{$code + 0})) {print("$greeting{$code + 0}, $name\n");}
	else {warn ("Illegal code for $name: $code\n")}
}
