#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = 'Contact us at support@example.com or sales@company.org for more information. You can also reach admin@test.net';

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Save found emails to a file with a random name
my $random_filename = "email_output_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $random_filename) or die "Could not open file '$random_filename' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);

print "\nEmails saved to: $random_filename\n";