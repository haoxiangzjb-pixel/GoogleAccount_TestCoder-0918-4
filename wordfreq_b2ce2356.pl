#!/usr/bin/perl
use strict;
use warnings;

# Check for input file argument
if (scalar(@ARGV) != 1) {
    die "Usage: perl $0 <filename>\n";
}

my $filename = $ARGV[0];

# Open the file
open(my $fh, '<', $filename) or die "Cannot open file '$filename': $!\n";

# Hash to store word frequencies
my %word_count;

# Read file line by line
while (my $line = <$fh>) {
    # Remove newline
    chomp $line;
    # Convert to lowercase
    $line = lc($line);
    # Extract words (alphanumeric sequences)
    while ($line =~ /\b(\w+)\b/g) {
        my $word = $1;
        $word_count{$word}++;
    }
}

close($fh);

# Sort words alphabetically and print with counts
print "Word Frequency Count:\n";
print "---------------------\n";
foreach my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}
