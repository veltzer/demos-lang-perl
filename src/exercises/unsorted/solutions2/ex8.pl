#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;

my($url);
$url = "http://www.google.com:80/test/test.html?id=1";
$url = "http://www.google.com/test/test.html?id=1";

my(@groups) = $url =~ m!^(.*)://([^:/]*)(:(\d+))?/([^?]*)(\?(.*))?$!;
my(@p) = @groups[0,1,3,4,6];
print "@p\n";
