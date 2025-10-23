#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename was provided
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if the file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open the file for reading
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";

# Hash to store word frequencies
my %word_count;

# Read the file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and split into words
    # Using \s+ to split on one or more whitespace characters
    my @words = split(/\s+/, lc($line));
    
    # Count each word
    foreach my $word (@words) {
        # Remove punctuation from the word
        $word =~ s/[^\w]//g;
        
        # Skip empty strings
        next if $word eq '';
        
        # Increment the count for this word
        $word_count{$word}++;
    }
}

# Close the file
close($fh);

# Print the word frequencies in descending order
print "Word frequencies in '$filename':\n";
print "-" x 40 . "\n";

# Sort by frequency (descending) then by word (ascending) for consistent output
foreach my $word (sort { $word_count{$b} <=> $word_count{$a} || $a cmp $b } keys %word_count) {
    printf "%-20s : %d\n", $word, $word_count{$word};
}