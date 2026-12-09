#!/usr/bin/perl

use strict;
use warnings;
use Carp qw(croak);

=pod

=cut

open(my $ph, "-|", "ls /etc | wc -l") || croak("unable to run ls: $!");
my $ls_output = <$ph>;
close($ph);
chomp($ls_output);
print "ls_output is $ls_output\n";

my $res=system("ls /etc | wc -l");
print "res is $res\n";

$res=system("ls /thisfolderdoesnotexist | wc -thisflagdoesnotexist");
print "res is $res\n";
