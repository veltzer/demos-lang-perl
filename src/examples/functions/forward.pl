#!/usr/bin/perl

=pod

This is an example of forward functions in perl.

=cut

use strict;
use warnings;

sub two;

sub one {
	print "one\n";
	return two;
}

sub two {
	print "two\n";
	return;
}

one
