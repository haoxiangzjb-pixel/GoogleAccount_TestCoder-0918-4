#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to find email addresses in text
sub extract_emails {
    my $text = shift;
    my @emails = ();
    
    # This regex pattern matches most common email formats:
    # - Starts with word characters, dots, underscores, hyphens, plus signs, or percent signs
    # - Followed by @
    # - Then domain name with possible subdomains
    # - Ends with a dot and top-level domain
    while ($text =~ /([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/g) {
        push @emails, $1;
    }
    
    return @emails;
}

# Test the function
my $test_string = 'Please contact john.doe@example.com or admin@site.org for more info. Also try support+help@company.co.uk or user_123@my-website.net';

my @results = extract_emails($test_string);

print "Email addresses found:\n";
foreach my $email (@results) {
    print "  $email\n";
}

# If a filename is provided as argument, search for emails in that file
if (scalar @ARGV > 0) {
    my $filename = $ARGV[0];
    open(my $file_handle, '<', $filename) or die "Cannot open file: $!";
    my $file_content = do { local $/; <$file_handle> };
    close($file_handle);
    
    my @file_results = extract_emails($file_content);
    
    print "\nEmails found in file '$filename':\n";
    foreach my $email (@file_results) {
        print "  $email\n";
    }
}