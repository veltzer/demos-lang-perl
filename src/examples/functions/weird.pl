#!/usr/bin/perl

use strict;
use warnings;
use diagnostics;

=pod

TBD

=cut

sub add1 {
	my $a = shift;
	my $b = shift;
	return $a+$b;
}

# teaching: one of the ways to read arguments that this file compares
sub add2 {  ## no critic (Subroutines::RequireArgUnpacking)
	my $a = shift @_;
	my $b = shift @_;
	return $a+$b;
}

sub add3 {
	my ($a, $b)=@_;
	return $a+$b;
}

# teaching: the prototype is one of the weird things this file shows
sub add4($$) {  ## no critic (Subroutines::ProhibitSubroutinePrototypes)
	my ($a, $b)=@_;
	return $a+$b;
}

sub mean {
	my(@numbers)=@_;
	my $sum=0;
	foreach my $num (@numbers) {
		$sum+=$num;
	}
	return $sum/scalar(@numbers);
}

sub what_does_this_return {
	my $a = shift;
	if ($a == 0) {
		my %dict=(k1=>'v1', k2=>'v2');
		return \%dict;
	}
	if ($a == 1) {
		return 7;
	}
	if ($a == 2) {
		return ('apple','orange');
	}
	if ($a%2 == 0) {
		return "hello";
	}
	# teaching: an explicit "return undef" is one of the weird things this file shows
	return undef; ## no critic (Subroutines::ProhibitExplicitReturnUndef)
}

my $a = 2;
my $b = 2;
my $c1 = add1 $a,$b;
my $c2 = add2 $a,$b;
my $c3 = add3 $a,$b;
my $c4 = add4 $a,$b;

print "did you that add1($a,$b)=$c1?\n";
print "did you that add2($a,$b)=$c2?\n";
print "did you that add3($a,$b)=$c3?\n";
print "did you that add4($a,$b)=$c4?\n";
print mean(2,3)."\n";
print mean(2,3,4)."\n";
print mean(2,3,4,5)."\n";
