#!/usr/bin/perl

=pod

This is a general script to grep using perl to overcome some of the deficiencies
of grep(1) grepping.

This example is without the diamond operator.

=cut

use strict;
use warnings;
use Carp qw(croak);

my($pattern)=$ARGV[0];
my($debug)=0;
my($print_filename)=1;

for(my($i)=1;$i<@ARGV;$i++) {
	my($filename)=$ARGV[$i];
	if($debug) {
		print 'filename is [$filename]\n';
	}
	open(my $fh, "<", $filename) || croak 'Cant open file [$filename]: $!';
	while(my $line=<$fh>) {
		if($line=~$pattern) {
			if($print_filename) {
				print $filename.': ';
			}
			print $line;
		}
	}
	close($fh) || croak('unable to close file [$filename]: $!');
}
