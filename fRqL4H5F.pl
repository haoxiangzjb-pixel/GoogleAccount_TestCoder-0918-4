#!/usr/bin/perl
use strict;
use warnings;

# Generated script to show error statistics from log file: /workspace/sample.log

# Total errors found: 4
my %error_counts = (
    'Database connection failed' => 2,
    'Invalid credentials' => 1,
    'Timeout occurred' => 1,
);

# Print the error statistics
print "Error Statistics from /workspace/sample.log:\n";
foreach my $error (sort keys %error_counts) {
    print "Error: $error - Count: $error_counts{$error}\n";
}
print "Total Errors: 4\n";
