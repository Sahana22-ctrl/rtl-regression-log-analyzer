# Automated RTL Regression & Simulation Log Analyzer (Tcl & Perl)

An EDA automation suite built using **Tcl** and **Perl** in a native **Linux CLI** environment to automate multi-seed RTL simulation runs (`./simv`) and generate pass/fail regression summary reports.

## Project Workflow
```text
+-------------------+     +-----------------------+     +--------------------+

|  run_regression   | --> |   Multi-Seed Logs     | --> |   parse_logs.pl    |
| (Tcl ./simv Run)  |     |  (sim_seed_*.log)     |     | (Regex Triage CLI) |
+-------------------+     +-----------------------+     +--------------------+
```

## Scripts (`scripts/`)
* **`run_regression.tcl`:** Automates batch simulation execution across multiple random seeds using the compiled simulation executable (`./simv`) in Linux, routing transcripts to `sim_logs/`.
* **`parse_logs.pl`:** Scans generated simulation logs using regular expressions to detect `ERROR`, `FATAL`, `WARNING`, and `TEST PASSED` signatures and prints a formatted summary table.

## Linux CLI Setup & Execution
```bash
# 1. Create/edit scripts in Linux terminal (e.g., nano scripts/run_regression.tcl)

# 2. Grant execute permissions
chmod +x scripts/run_regression.tcl scripts/parse_logs.pl

# 3. Run batch regression
./scripts/run_regression.tcl

# 4. Parse simulation logs using Perl
perl scripts/parse_logs.pl
```

