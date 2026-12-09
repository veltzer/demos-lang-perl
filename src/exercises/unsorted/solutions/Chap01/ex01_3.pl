#!/usr/bin/perl

# Exercise 1.3

=pod

=cut

use strict;
use warnings;

# Read address label information from a file

my($last_name) = <>;
chomp($last_name);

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

print("$first $last_name\n");
print("$addr\n");
print("$city, $state $zip\n");

