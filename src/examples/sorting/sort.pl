#!/usr/bin/perl

=pod

Demo use of sort with a 'g' discrimation function 

=cut

use strict;
use warnings;

my(@l)=('gabriel','mark','yaron','gilad','hila','yossi','raffi');
sub g_last {
	if(substr($a,0,1) eq 'g') {
		return 1;
	}
	if(substr($b,0,1) eq 'g') {
		return -1;
	}
	return $a cmp $b;
}
my(@r)=sort g_last @l;
print "@r\n";
