#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;

my($login);
do
{
	print "Enter login> ";
	$login = <>;
	chomp $login;
} while ($login eq "");

print "Enter full name> ";
my($name) = <>;
chomp $name;

print "Enter password> ";
my($password) = <>;
chomp $password;

print "Login: [$login]\n";
print "Name: [$name]\n";
print "Password: [$password]\n";
