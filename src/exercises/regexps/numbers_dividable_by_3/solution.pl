#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;

# Short version
print map { "$_\n" } grep { $_ % 3 == 0 } /\d+/g while (<>);

exit;

# Long version
# teaching: the second solution is shown after the first one's exit, never run
while (<>) {  ## no critic (ControlStructures::ProhibitUnreachableCode)
	foreach (/\d+/g) {
		print "$_\n" if ($_ % 3 == 0);
	}
}
