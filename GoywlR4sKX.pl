#!/usr/bin/perl
use strict;
use warnings;

# Generated script with log error statistics

# Error counts from log file:
# CRITICAL: 1
# ERROR: 4
# EXCEPTION: 1
# FATAL: 1
# WARNING: 2

# You can use these values in your application
my %error_statistics = (
    'CRITICAL' => 1,
    'ERROR' => 4,
    'EXCEPTION' => 1,
    'FATAL' => 1,
    'WARNING' => 2,
);

# Print summary
print "Error Statistics:\n";
for my $type (sort keys %error_statistics) {
    print "$type: $error_statistics{$type}\n";
}

# Total errors
my $total_errors = 0;
for my $count (values %error_statistics) {
    $total_errors += $count;
}
print "Total errors: $total_errors\n";
