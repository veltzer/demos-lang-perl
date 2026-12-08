#!/usr/bin/perl

use strict;
use warnings;

=pod

=cut

my(@array)=(1,2,3,4);

my(@reversed)=reverse_array(@array);

print "@reversed\n";

sub reverse_array
{
	my(@list)=@_;
	# return empty array if we got no input
	return(()) if(@list==0);
	# first pop the last element and place it at the beging and the rest is
	# the return value from the recusion
	return(pop(@list),reverse_array(@list));
}

sub another_version
{
	my(@list)=@_;
	# return empty array if we got no input
	return(()) if(@list==0);
	# notice that we have to shift before calling the recursion or
	# we will get a deep recusion
	my($arg);
	$arg=shift(@list);
	return(reverse_array(@list),shift(@list));
}
