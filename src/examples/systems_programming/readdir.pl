#!/usr/bin/perl

=pod

A simple demo of the perl 'readdir' function.

=cut

use strict;
use warnings;
use Carp qw(croak);

my($dir)=".";
opendir(my $fd, $dir) || croak("error in opendir [$!]");
while(my $file=readdir($fd)) {
	print $file."\n";
}
closedir($fd) || croak("error in closedir [$!]");
