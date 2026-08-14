# Synchronous Counter

## Description

A 4-bit synchronous up counter designed using Verilog HDL. The counter increments its binary value on every active clock edge and can be reset to zero.

## Features

* 4-bit synchronous up counter
* Common clock for all flip-flops
* Synchronous reset
* Counts from 0 to 15
* Automatically wraps from 15 back to 0
* Suitable for FPGA and digital logic applications

## Inputs

| Input   | Description       |
| ------- | ----------------- |
| `clk`   | Clock signal      |
| `reset` | Synchronous reset |

## Output

| Output  | Description          |
| ------- | -------------------- |
| `count` | 4-bit counter output |

## Working Principle

The counter changes its value only on the rising edge of the clock. When `reset` is active, the counter is set to `0000`; otherwise, it increments by one on every clock cycle.

## Project Files

* `synchronous_counter.v` - Main Verilog design
* `synchronous_counter_tb.v` - Testbench
* `block_diagram.png` - Block diagram
* `expected_output.txt` - Expected simulation output

## Simulation

Using Icarus Verilog:

```bash
iverilog -o counter_sim synchronous_counter.v synchronous_counter_tb.v
vvp counter_sim
```

## Applications

* Digital clocks
* Frequency dividers
* Digital timers
* Sequence generation
* Digital control systems
