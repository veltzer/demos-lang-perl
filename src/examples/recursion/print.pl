#!/usr/bin/perl

=pod

This function prints an array in reverse order.
Obviously this is not a very efficient solution since
this will require lots of stack.
It's much better to do it using an index.

=cut

use strict;
use warnings;

sub rev_print {
	my(@list)=@_;
	if(@list) {
		my($final)=pop(@list);
		print $final."\n";
		return rev_print(@list);
	}
	return;
}

my(@array)=(1,2,3,4,5,6);
rev_print(@array);
