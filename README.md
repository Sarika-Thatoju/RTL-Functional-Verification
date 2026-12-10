# RTL-Functional-Verification
FIFO Design and Functional Verification using Verilog and Icarus Verilog

# RTL Functional Verification – FIFO Design

## Project Overview
Designed and verified a synchronous First-In First-Out (FIFO) buffer using Verilog HDL. The project demonstrates RTL design, functional verification, simulation, and waveform debugging.

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- VS Code

## Project Structure
- `rtl/` – FIFO RTL design
- `testbench/` – Verilog testbench
- `simulation/` – Simulation waveform output

## Verification Scenarios
- Reset operation
- FIFO empty condition
- FIFO write operation
- FIFO read operation
- FIFO full condition
- FIFO data ordering
- Write attempt when full
- Read attempt when empty

## How to Run

Compile:
```bash
iverilog -g2012 -o fifo_test rtl/fifo.v testbench/fifo_tb.v
```

Run:
```bash
vvp fifo_test
```

View waveform:
```bash
gtkwave simulation/fifo.vcd
```

## Skills Demonstrated
Verilog RTL Design | Digital Verification | Functional Testing | Testbench Development | Simulation | Waveform Debugging

## Project Status
Simulation and verification results should be documented after successful execution.
