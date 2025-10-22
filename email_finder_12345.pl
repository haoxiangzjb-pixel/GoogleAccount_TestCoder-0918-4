#!/usr/bin/perl
use strict;
use warnings;

# Function to find email addresses in a string using regex
sub find_emails {
    my $text = shift;
    my @emails;
    
    # Regular expression to match email addresses
    # This pattern looks for:
    # - alphanumeric characters, dots, underscores, percent signs, plus signs, or hyphens before @
    # - @ symbol
    # - alphanumeric characters, dots, or hyphens for domain
    # - dot followed by 2-4 letters for TLD
    while ($text =~ /([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4})/g) {
        push @emails, $1;
    }
    
    return @emails;
}

# Example usage
my $sample_text = 'Contact us at support@example.com or sales@company.org. You can also reach admin@my-website.net or info+newsletter@business.co.uk';

my @found_emails = find_emails($sample_text);

print "Found email addresses:\n";
foreach my $email (@found_emails) {
    print "- $email\n";
}

# Example of reading from a file and finding emails
if (@ARGV) {
    my $filename = $ARGV[0];
    open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";
    my $content = do { local $/; <$fh> };
    close($fh);
    
    my @file_emails = find_emails($content);
    print "\nEmails found in file '$filename':\n";
    foreach my $email (@file_emails) {
        print "- $email\n";
    }
}