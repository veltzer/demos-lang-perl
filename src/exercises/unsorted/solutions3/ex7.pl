#!/usr/bin/perl

=pod

=cut

use strict;
use warnings;
use Carp qw(croak);

if ($#ARGV<2) {
	print "usgae: ex7-1.pl <block-size> <file-name> <record-number> [value-to-insert]\n";
	exit;
}
my($size, $filename, $record_number, $value) = @ARGV;

my($loc) = $record_number*$size;

if (defined($value)) {
	if (length($value)!=$size) {
		print "value ($value) must be $size bytes long\n";
		exit;
	}
	print "writing $value to $filename record $record_number\n";
	open(my $fh, ">>", $filename) || die "can not open file $filename: $!\n";
	seek($fh, $loc, 0) || die "can not seek file $filename to $loc: $!\n";
	print tell($fh)." $loc";
	print("a"x($loc-tell($fh))) if tell($fh)<$loc;
	print($fh $value);
	close($fh);
} else {
	print "reading record $record_number from $filename\n";
	open(my $fh, "<", $filename) || die "can not open file $filename: $!\n";
	seek($fh, $loc, 0) || die "can not seek file $filename to $loc: $!\n";
	read($fh, $value, $size)==$size || croak "can not read";
	print "DATA:".$value."\n";
	close($fh);
}

