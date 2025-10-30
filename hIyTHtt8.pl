#!/usr/bin/perl
use strict;
use warnings;

# Error statistics from log file: test.log
# Generated on Thu Oct 30 15:49:24 2025

# Error counts:
my $CRITICAL_COUNT = 2;
my $ERROR_COUNT = 3;
my $FATAL_COUNT = 1;
my $WARNING_COUNT = 2;

print "Error Statistics:\n";
print "==============\n";
print "CRITICAL: $CRITICAL_COUNT\n";
print "ERROR: $ERROR_COUNT\n";
print "FATAL: $FATAL_COUNT\n";
print "WARNING: $WARNING_COUNT\n";

# Total errors
my $TOTAL_ERRORS = 6;
print "Total errors: $TOTAL_ERRORS\n";
