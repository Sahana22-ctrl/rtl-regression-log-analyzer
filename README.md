# Automated RTL Regression & Simulation Log Analyzer (Tcl & Perl)

An EDA automation suite built using **Tcl** and **Perl** to streamline batch RTL compilation, multi-seed SystemVerilog testbench regressions, and automated pass/fail log triage in a Linux CLI environment.

## Project Workflow
```text
+-------------------+     +-----------------------+     +--------------------+

|  run_regression   | --> |   Multi-Seed Logs     | --> |   parse_logs.pl    |
|  (Tcl Batch Run)  |     |  (sim_seed_*.log)     |     | (Regex Triage CLI) |
+-------------------+     +-----------------------+     +--------------------+
```

## Scripts (`scripts/`)
* **`run_regression.tcl`:** Automates library initialization (`vlib`), RTL/testbench compilation (`vlog`), and batch simulation runs across multiple constrained-random seeds (`-sv_seed`), routing individual transcripts to `sim_logs/`.
* **`parse_logs.pl`:** Scans generated simulation logs using regular expressions to flag `ERROR`, `FATAL`, `WARNING`, and `TEST PASSED` signatures, outputting a consolidated summary table.

## How to Run
```bash
# 1. Execute batch regression
vsim -c -do scripts/run_regression.tcl

# 2. Parse simulation logs and generate summary report
perl scripts/parse_logs.pl
```
