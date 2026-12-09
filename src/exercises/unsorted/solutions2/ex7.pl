#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;

while (<>) { 
	s/\d+/length($&)/gex;
	print; 
}
