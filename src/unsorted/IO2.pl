#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;

use IO::File;

my($fh) = IO::File->new("</etc/passwd") || die "Problem: $!\n";
$fh->close();

while (<$fh>) {
	print;
}
