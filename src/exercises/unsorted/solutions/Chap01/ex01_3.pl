#!/usr/bin/perl

# Exercise 1.3

=pod

=cut

use strict;
use warnings;

# Read address label information from a file

my($last) = <>;
chomp($last);

my($first) = <>;
chomp($first);

my($addr) = <>;
chomp($addr);

my($city) = <>;
chomp($city);

my($state) = <>;
chomp($state);

my($zip) = <>;
chomp($zip);

print("$first $last\n");
print("$addr\n");
print("$city, $state $zip\n");

