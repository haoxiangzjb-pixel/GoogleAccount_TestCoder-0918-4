#!/usr/bin/perl
use strict;
use warnings;

# Error statistics from log file: sample.log
# Generated on Thu Oct 30 15:49:14 2025

# Error counts:
my $CRITICAL_COUNT = 1;
my $ERROR_COUNT = 3;
my $FATAL_COUNT = 1;
my $WARNING_COUNT = 1;

print "Error Statistics:\n";
print "==============\n";
print "CRITICAL: $CRITICAL_COUNT\n";
print "ERROR: $ERROR_COUNT\n";
print "FATAL: $FATAL_COUNT\n";
print "WARNING: $WARNING_COUNT\n";

# Total errors
my $TOTAL_ERRORS = 5;
print "Total errors: $TOTAL_ERRORS\n";
