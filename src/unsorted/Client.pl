#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;

use IO::Socket;

my($sock) = IO::Socket::INET->new(
	PeerAddr => $ARGV[0],
	PeerPort => 80,
	Proto => 'tcp'
);

die "create/connect error: $!\n" unless $sock;

$sock->print("GET /\n");

while (<$sock>) {
	print;
}
