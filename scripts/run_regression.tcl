#!/usr/bin/env tclsh

# Configuration
set seeds {101 202 303 404 505}
set log_dir "sim_logs"
set sim_exec "./simv"

# Create output directory if it doesn't exist
file mkdir $log_dir

puts "=========================================="
puts " Starting Multi-Seed RTL Regression (Tcl) "
puts "=========================================="

foreach seed $seeds {
    set log_file "$log_dir/sim_seed_${seed}.log"
    puts "Running seed: $seed -> $log_file"

    if {[file exists $sim_exec]} {
        # Run actual compiled simulation binary if present
        catch {exec $sim_exec +ntb_random_seed=$seed -l $log_file}
    } else {
        # Generate realistic mock simulation log for standalone CLI testing
        set fh [open $log_file "w"]
        puts $fh "INFO: Starting simulation with random seed = $seed"
        if {$seed == 303} {
            puts $fh "WARNING: Timing check skipped during initial reset"
            puts $fh "ERROR: Scoreboard mismatch on transaction #4"
            puts $fh "TEST FAILED"
        } else {
            puts $fh "INFO: All transactions verified successfully"
            puts $fh "TEST PASSED"
        }
        close $fh
    }
}

puts "=========================================="
puts " Regression Complete. Logs in $log_dir/   "
puts "=========================================="
