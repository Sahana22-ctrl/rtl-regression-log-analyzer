#!/usr/bin/perl
use strict;
use warnings;

my $log_dir = "sim_logs";

# Open the simulation logs directory
opendir(my $dh, $log_dir) or die "Error: Cannot open directory '$log_dir': $!\n";
my @logs = grep { /\.log$/ && -f "$log_dir/$_" } readdir($dh);
closedir($dh);

die "No .log files found in '$log_dir'. Run ./run_regression.tcl first.\n" unless @logs;

# Print report header
print "\n============================================================\n";
printf("%-24s | %-8s | %-8s | %-8s\n", "Log File", "Status", "Errors", "Warnings");
print "------------------------------------------------------------\n";

my ($total_runs, $total_pass, $total_fail) = (0, 0, 0);

foreach my $file (sort @logs) {
    open(my $fh, '<', "$log_dir/$file") or die "Cannot open $file: $!\n";
    my ($errors, $warnings, $passed) = (0, 0, 0);

    while (my $line = <$fh>) {
        $errors++   if $line =~ /\b(UVM_ERROR|UVM_FATAL|ERROR)\b/i;
        $warnings++ if $line =~ /\b(UVM_WARNING|WARNING)\b/i;
        $passed = 1 if $line =~ /\bTEST PASSED\b/i;
    }
    close($fh);

    $total_runs++;
    my $status;
    if ($passed && $errors == 0) {
        $status = "PASS";
        $total_pass++;
    } else {
        $status = "FAIL";
        $total_fail++;
    }

    printf("%-24s | %-8s | %-8d | %-8d\n", $file, $status, $errors, $warnings);
}

print "============================================================\n";
printf("Summary: %d Total | %d Passed | %d Failed\n\n", $total_runs, $total_pass, $total_fail);
