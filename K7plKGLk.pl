#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [error_pattern]\n";
    print "Example: $0 /path/to/logfile.log\n";
    print "Example with custom pattern: $0 /path/to/logfile.log 'ERROR|FATAL'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'ERROR';

# Check if log file exists
if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $line_number = 0;
my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    $line_number++;
    chomp $line;
    
    # Check if the line contains the error pattern (case insensitive)
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, { number => $line_number, content => $line };
    }
}

close($fh);

# Print results
print "Log file: $log_file\n";
print "Error pattern: $error_pattern\n";
print "Total errors found: $error_count\n";
print "\nError details:\n";
print "-" x 50 . "\n";

foreach my $error (@error_lines) {
    print "Line $error->{number}: $error->{content}\n";
}

# Generate random filename for the script
my $random_filename = generate_random_filename();

# Read the current script content
my $script_content = do { local $/; open my $script_fh, '<', __FILE__ or die "Could not read own file: $!"; <$script_fh> };

# Write this script to a file with random name
open(my $out_fh, '>', $random_filename) or die "Could not create file '$random_filename': $!";
print $out_fh $script_content;
close($out_fh);

print "\nScript saved to: $random_filename\n";