#!/usr/bin/perl

=pod

An example of overriding functions in perl.

=cut

use strict;
use warnings;

sub myfunc {
	print "This is myfunc, first version\n";
	return;
}

# teaching: redefining a function is the point of this example
no warnings 'redefine';  ## no critic (TestingAndDebugging::ProhibitNoWarnings)

sub myfunc {
	print "This is myfunc, second version\n";
	return;
}

myfunc();
