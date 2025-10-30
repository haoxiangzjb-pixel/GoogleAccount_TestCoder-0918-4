#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    open my $fh, '<', $log_file or die "Cannot open '$log_file': $!";
    
    my %error_counts = (
        'ERROR' => 0,
        'WARNING' => 0,
        'FATAL' => 0,
        'CRITICAL' => 0
    );
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Count different types of errors
        $error_counts{'ERROR'}++ if $line =~ /\bERROR\b/i;
        $error_counts{'WARNING'}++ if $line =~ /\bWARNING\b/i;
        $error_counts{'FATAL'}++ if $line =~ /\bFATAL\b/i;
        $error_counts{'CRITICAL'}++ if $line =~ /\bCRITICAL\b/i;
    }
    
    close $fh;
    
    return %error_counts;
}

# Main execution
print "Log File Parser\n";
print "==============\n";

# Check if log file is provided as argument
my $log_file = $ARGV[0] || 'sample.log';

# If no log file exists, create a sample one
if (!-e $log_file) {
    print "Creating a sample log file: $log_file\n";
    open my $fh, '>', $log_file or die "Cannot create '$log_file': $!";
    print $fh "2023-01-01 10:00:00 INFO Application started\n";
    print $fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
    print $fh "2023-01-01 10:02:00 WARNING Low memory\n";
    print $fh "2023-01-01 10:03:00 ERROR File not found\n";
    print $fh "2023-01-01 10:04:00 INFO User logged in\n";
    print $fh "2023-01-01 10:05:00 FATAL Server crashed\n";
    print $fh "2023-01-01 10:06:00 CRITICAL System failure\n";
    print $fh "2023-01-01 10:07:00 ERROR Connection timeout\n";
    close $fh;
}

# Parse the log file
my %errors = parse_log_file($log_file);

# Generate a random filename for the output script
my $output_file = generate_random_filename();

# Create the output script that contains the error statistics
open my $out_fh, '>', $output_file or die "Cannot create '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";
print $out_fh "# Error statistics from log file: $log_file\n";
print $out_fh "# Generated on " . localtime() . "\n\n";

print $out_fh "# Error counts:\n";
for my $error_type (sort keys %errors) {
    print $out_fh "my \$${error_type}_COUNT = $errors{$error_type};\n";
}

print $out_fh "\nprint \"Error Statistics:\\n\";\n";
print $out_fh "print \"==============\\n\";\n";
for my $error_type (sort keys %errors) {
    print $out_fh "print \"$error_type: \$${error_type}_COUNT\\n\";\n";
}

print $out_fh "\n# Total errors\n";
my $total_errors = $errors{'ERROR'} + $errors{'FATAL'} + $errors{'CRITICAL'};
print $out_fh "my \$TOTAL_ERRORS = $total_errors;\n";
print $out_fh "print \"Total errors: \$TOTAL_ERRORS\\n\";\n";

close $out_fh;

print "Log parsing completed.\n";
print "Error statistics saved to: $output_file\n";
print "\nError counts:\n";
for my $error_type (sort keys %errors) {
    print "$error_type: $errors{$error_type}\n";
}
print "Total errors: $total_errors\n";

print "\nTo run the generated script:\n";
print "perl $output_file\n";