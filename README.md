# Multicycle RV32I Processor

A multicycle RV32I processor implementing a subset of the RISC-V ISA in Verilog, validated on a Xilinx Spartan-7 FPGA.

## Overview

This project implements a multicycle RISC-V processor using a behavioral finite state machine (FSM) for control and a shared datapath for instruction execution.

Unlike a single-cycle processor, the multicycle architecture reuses hardware resources across multiple clock cycles, allowing the processor to perform instruction fetch, decode, execution, memory access, and write-back through separate control states.

The processor was designed, simulated, and tested on a Boolean Board featuring a Spartan-7 FPGA.

## Architecture

- Multicycle FSM-based control unit
- Shared ALU for arithmetic, logical, address, branch, and PC calculations
- Unified instruction and data memory
- 32-bit datapath
- 32-bit program counter
- Register file with hardwired zero register (`x0`)
- Intermediate registers for datapath sequencing
- Multiplexed LED interface for observing processor state on FPGA


## Supported Instructions

The implemented instruction subset includes the following:

| Instruction Type | Instructions |
|---|---|
| R-Type | ADD, SUB, AND, OR, XOR, SLT, SLTU |
| I-Type | ADDI, SLTI, XORI, ORI, ANDI |
| Load | LW |
| Store | SW |
| Branch | BEQ, BNE |
| Jump | JAL |

**Note:** This is a subset implementation and is not a fully RV32I-compliant processor.

## Multicycle Execution

Instructions execute over multiple clock cycles according to the FSM control sequence.

| Instruction | Execution Cycles |
|---|---:|
| R-Type | 5 |
| I-Type | 5 |
| LW | 7 |
| SW | 5 |
| BEQ / BNE | 5 |
| JAL | 5 |

The shared ALU performs arithmetic and logical operations, effective address generation, branch target calculations, jump target calculations, and program counter updates.

## FPGA Implementation

| Parameter | Value |
|---|---|
| FPGA Board | Boolean Board |
| FPGA Family | Xilinx Spartan-7 |
| Device | 7s50csga324-1 |
| Toolchain | Vivado 2018.2 |
| Clock Frequency | 100 MHz |
| Clock Period | 10 ns |
| Implementation Status | Fully Placed |

### Post-Placement Resource Utilization

| Resource | Used | Available | Utilization |
|---|---:|---:|---:|
| Slice LUTs | 509 | 32,600 | 1.56% |
| Slice Registers | 212 | 65,200 | 0.33% |
| Block RAM Tiles | 0.5 | 75 | 0.67% |
| DSPs | 0 | 120 | 0.00% |
| Bonded I/O | 25 | 210 | 11.90% |
| BUFGCTRL | 1 | 32 | 3.13% |

The memory implementation uses one RAMB18E1 block and distributed RAM resources.

### Timing Results

| Timing Parameter | Value |
|---|---:|
| Clock Period | 10 ns |
| Worst Negative Slack (WNS) | +1.062 ns |
| Worst Hold Slack (WHS) | +0.046 ns |
| Worst Pulse Width Slack (WPWS) | +3.750 ns |

The reported setup, hold, and pulse-width slack values are positive under the applied timing constraints.

*Resource utilization values are taken from the post-placement report. Timing values are reported from the implementation run.*

## Verification

The processor was verified through simulation and FPGA testing.

- Tested arithmetic and logical instructions
- Verified register file updates and register `x0` behavior
- Tested memory read and write operations
- Verified conditional branch behavior
- Tested jump instructions and PC updates
- Executed loop-based programs on FPGA
- Observed PC and register-file contents through multiplexed LED outputs

## Repository Contents

| File | Description |
|---|---|
| `top.v` | Processor top-level module |
| `control.v` | FSM-based control unit |
| `datapath.v` | Processor datapath |
| `ALU.v` | Arithmetic and logic unit |
| `PC.v` | Program counter |
| `regfile.v` | Register file |
| `registers.v` | Intermediate datapath registers |
| `Unified_mem.v` | Unified instruction and data memory |
| `mux6.v` | Multiplexer module |
| `top_test.v` | Processor testbench |
| `filetest.v` | Register file testbench |
| `test_mem.v` | Memory testbench |
| `program.mem` | Program initialization file |
| `constraint.xdc` | FPGA pin and timing constraints |
| `RV32I_Multicycle.xpr` | Vivado project file |

## Future Improvements

- Expand the supported RV32I instruction set
- Implement pipelined execution
- Improve verification coverage with a more comprehensive testbench
- Add performance characterization using execution cycle counts and benchmark programs
- Explore synthesis and physical design optimization

## Author

Designed and implemented as an RTL and FPGA design project.

