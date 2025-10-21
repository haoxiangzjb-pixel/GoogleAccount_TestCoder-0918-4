#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        die "Error: Log file '$log_file' does not exist!\n";
    }
    
    # Hash to store error counts
    my %error_counts = (
        'ERROR' => 0,
        'WARNING' => 0,
        'CRITICAL' => 0,
        'FATAL' => 0,
        'EXCEPTION' => 0
    );
    
    # Open and read the log file
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Count different types of errors
        for my $error_type (keys %error_counts) {
            if ($line =~ /\b$error_type\b/i) {
                $error_counts{$error_type}++;
            }
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# Function to create the output Perl script with error counts
sub create_output_script {
    my (%error_counts) = @_;
    
    my $output_filename = generate_random_filename();
    
    open(my $out_fh, '>', $output_filename) or die "Cannot create output file '$output_filename': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    print $out_fh "# Generated script with log error statistics\n\n";
    
    print $out_fh "# Error counts from log file:\n";
    for my $error_type (sort keys %error_counts) {
        print $out_fh "# $error_type: $error_counts{$error_type}\n";
    }
    
    print $out_fh "\n# You can use these values in your application\n";
    print $out_fh "my \%error_statistics = (\n";
    for my $error_type (sort keys %error_counts) {
        print $out_fh "    '$error_type' => $error_counts{$error_type},\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# Print summary\n";
    print $out_fh "print \"Error Statistics:\\n\";\n";
    print $out_fh "for my \$type (sort keys \%error_statistics) {\n";
    print $out_fh "    print \"\$type: \$error_statistics{\$type}\\n\";\n";
    print $out_fh "}\n\n";
    
    print $out_fh "# Total errors\n";
    print $out_fh "my \$total_errors = 0;\n";
    print $out_fh "for my \$count (values \%error_statistics) {\n";
    print $out_fh "    \$total_errors += \$count;\n";
    print $out_fh "}\n";
    print $out_fh "print \"Total errors: \$total_errors\\n\";\n";
    
    close($out_fh);
    
    print "Generated output script: $output_filename\n";
    return $output_filename;
}

# Main script execution
sub main {
    # Check if log file is provided as argument
    if (@ARGV < 1) {
        print "Usage: $0 <log_file_path>\n";
        print "This script parses a log file, counts errors, and creates a new Perl script with the statistics.\n";
        exit(1);
    }
    
    my $log_file = $ARGV[0];
    
    print "Parsing log file: $log_file\n";
    
    # Parse the log file
    my %error_counts = parse_log_file($log_file);
    
    # Display initial results
    print "Error counts found:\n";
    for my $error_type (sort keys %error_counts) {
        print "$error_type: $error_counts{$error_type}\n";
    }
    
    # Create output script with the results
    my $output_script = create_output_script(%error_counts);
    
    print "Successfully created Perl script with error statistics: $output_script\n";
}

# Run main function
main();