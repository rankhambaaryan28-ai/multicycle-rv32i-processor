# Multicycle RV32I Processor

A multicycle implementation of a subset of the RV32I instruction set architecture (ISA), designed in Verilog and implemented on a Spartan-7 FPGA.

## Overview

This project implements a multicycle RISC-V processor using a finite state machine (FSM)-based control unit and a shared datapath. The design reuses hardware resources across multiple clock cycles to execute instructions.

## Architecture

The processor consists of the following major components:

- **Control Unit:** FSM-based controller generating the required control signals for instruction execution.
- **Datapath:** Coordinates instruction execution, register transfers, ALU operations, and program counter updates.
- **ALU:** Performs arithmetic and logical operations.
- **Register File:** Stores the processor's general-purpose registers.
- **Unified Memory:** Shared instruction and data memory.
- **Program Counter (PC):** Tracks instruction addresses.
- **Multiplexers:** Route data and control signals across the datapath.

## Implementation

- **ISA:** RV32I subset
- **HDL:** Verilog
- **Architecture:** Multicycle
- **Control:** FSM-based
- **Target FPGA:** Spartan-7
- **Clock Frequency:** 100 MHz

## Verification

The processor was tested using simulation and FPGA implementation.

Verification included:
- Standalone register file testing
- Unified memory testing
- Arithmetic and logical instruction execution
- Conditional branching
- Jump instructions
- Program execution and register-state validation

## Repository Structure

- `ALU.v` – Arithmetic and logic unit
- `PC.v` – Program counter
- `Unified_mem.v` – Unified instruction and data memory
- `control.v` – FSM-based control unit
- `datapath.v` – Processor datapath
- `mux6.v` – Multiplexer
- `regfile.v` – Register file
- `registers.v` – Register storage
- `top.v` – Processor integration
- `top_test.v` – Processor testbench
- `filetest.v` – Register file testbench
- `test_mem.v` – Unified memory testbench
- `program.mem` – Test program
- `constraint.xdc` – FPGA constraints
- `RV32I_Multicycle.xpr` – Vivado project file

## Future Improvements

- Pipelined implementation
- Extended RV32I instruction support
- Further performance characterization
