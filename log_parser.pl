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

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist.\n";
        return;
    }
    
    # Hash to store error counts
    my %error_counts = ();
    my $total_errors = 0;
    
    # Open and read the log file
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Check if the line contains an error
        if ($line =~ /ERROR/) {
            $total_errors++;
            
            # Extract the error message part
            if ($line =~ /ERROR\s+(.+)/) {
                my $error_msg = $1;
                $error_counts{$error_msg}++;
            } else {
                # If no specific error message, just count as general error
                $error_counts{"General ERROR"}++;
            }
        }
    }
    
    close($fh);
    
    # Generate random filename
    my $random_filename = generate_random_filename();
    
    # Create the output Perl script
    open(my $out_fh, '>', $random_filename) or die "Could not create file '$random_filename': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# Generated script to show error statistics from log file: $log_file\n\n";
    
    print $out_fh "# Total errors found: $total_errors\n";
    print $out_fh "my \%error_counts = (\n";
    
    # Print error counts
    foreach my $error (sort keys %error_counts) {
        print $out_fh "    '$error' => $error_counts{$error},\n";
    }
    
    print $out_fh ");\n\n";
    
    print $out_fh "# Print the error statistics\n";
    print $out_fh "print \"Error Statistics from $log_file:\\n\";\n";
    print $out_fh "foreach my \$error (sort keys \%error_counts) {\n";
    print $out_fh "    print \"Error: \$error - Count: \$error_counts{\$error}\\n\";\n";
    print $out_fh "}\n";
    print $out_fh "print \"Total Errors: $total_errors\\n\";\n";
    
    close($out_fh);
    
    print "Log parsing completed.\n";
    print "Total errors found: $total_errors\n";
    print "Results saved to: $random_filename\n";
    
    # Print the error breakdown
    print "\nError breakdown:\n";
    foreach my $error (sort keys %error_counts) {
        print "  $error: $error_counts{$error}\n";
    }
    
    return $random_filename;
}

# Main script execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = parse_log_file($log_file);

print "\nGenerated script content:\n";
print "------------------------\n";

# Display the content of the generated file
open(my $display_fh, '<', $output_file) or die "Could not open generated file '$output_file': $!";
while (my $line = <$display_fh>) {
    print $line;
}
close($display_fh);