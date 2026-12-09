#!/usr/bin/perl

use warnings;

=pod

This script parses a url

=cut

use strict;
use warnings;

my($url_to_parse)="http://www.microsoft.com:8080/unregister/force.asp?please=yes";

# the url is built from named pieces; the capture numbering is that of the
# pieces in order: 1,2 protocol, 3,4 host, 5,6 port, 7,8 path, 9,10 arguments
my($protocol_re)=qr/((\w+):\/\/)?/x; # this is the protocol
my($host_re)=qr/((\w+\.)+\w+)/x; # this is the host
my($port_re)=qr/(:(\d+))?/x; # this is the port
my($path_re)=qr/((\/[\.\w]+)*)/x; # this is the path
my($arguments_re)=qr/(\?([\.\w=,]+))?/x; # these are the arguments

my($proto,$host,$port,$path,$arguments)=(
	$url_to_parse=~m/^$protocol_re$host_re$port_re$path_re$arguments_re$/x
)[1,2,5,6,9];
print "proto is $proto\n";
print "host is $host\n";
print "port is $port\n";
print "path is $path\n";
print "arguments is $arguments\n";
