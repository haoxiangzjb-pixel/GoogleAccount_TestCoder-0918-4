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
    return "log_parser_$random_string.pl";
}

# Main script content
my $script_content = <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Cannot open file '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # Check for common error patterns (case insensitive)
    if ($line =~ /error|exception|critical|fatal|warning/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Print the results
print "Log file: $log_file\n";
print "Total errors found: $error_count\n";

if (@error_lines) {
    print "\nError entries:\n";
    for my $error_line (@error_lines) {
        print "$error_line\n";
    }
} else {
    print "No errors found in the log file.\n";
}

# Save results to a summary file
my $output_file = $log_file . "_error_summary.txt";
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";
print $out_fh "Log file: $log_file\n";
print $out_fh "Total errors found: $error_count\n";
print $out_fh "\nError entries:\n";
for my $error_line (@error_lines) {
    print $out_fh "$error_line\n";
}
close($out_fh);

print "\nResults saved to: $output_file\n";
EOF

# Generate a random filename
my $random_filename = generate_random_filename();

# Write the script to the randomly named file
open(my $out_fh, '>', $random_filename) or die "Cannot create file '$random_filename': $!";
print $out_fh $script_content;
close($out_fh);

print "Log parser script has been created: $random_filename\n";
print "To use it, run: perl $random_filename <log_file_path>\n";