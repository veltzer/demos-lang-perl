#!/usr/bin/perl

# Exercise 3.1 - Select a language in which to be greeted

=pod

=cut

use strict;
use warnings;

print("Choose a language:\n\n");
print(" 1 - English\n");
print(" 2 - Australian\n");
print(" 3 - Spanish\n");
print(" 4 - French\n\n");
print("Your choice (1-4)? ");

my($choice) = <>;
chop($choice);

my(%greeting) = (1 => "Hello", 2 => "G'day", 3 => "Buenos dias", 4 => "Bonjour");
die("\nIllegal choice: $choice\n") unless (exists($greeting{$choice + 0}));
print("\n$greeting{$choice + 0}\n");
