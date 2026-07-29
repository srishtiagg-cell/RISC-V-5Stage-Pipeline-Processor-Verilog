# RISC-V-5Stage-Pipeline-Processor-Verilog
32-bit RISC-V RV32I 5-Stage Pipelined Processor using Verilog HDL

Project Overview

This project presents the design and implementation of a 32-bit RISC-V (RV32I) 5-stage pipelined processor using Verilog HDL. The processor was designed in a modular manner and functionally verified through simulation using Icarus Verilog (iverilog & vvp). The execution of instructions and control signals was analysed using GTKWave.

The design integrates all the major components of a pipelined RISC-V processor, including the Program Counter, Instruction Memory, Register File, Immediate Generator, Control Unit, ALU, Data Memory, Pipeline Registers, Hazard Detection Unit, and Forwarding Unit into a complete 5-stage pipelined datapath.

Each module and the complete processor were verified using Verilog testbenches and VCD waveform analysis.


---

Features

32-bit RISC-V RV32I processor architecture

5-stage pipelined datapath implementation

Modular Verilog HDL design

Arithmetic and logical operations

Immediate instruction support

Load and store instruction support

Branch instruction support

Register file implementation

Instruction and data memory

Main Decoder and ALU Decoder

Pipeline registers (IF/ID, ID/EX, EX/MEM, MEM/WB)

Hazard Detection Unit

Data Forwarding Unit

Pipeline stall and flush control

Individual module-level verification

Complete pipelined processor simulation and verification



---

Tools and Technologies

Verilog HDL

Icarus Verilog (iverilog & vvp)

GTKWave

RISC-V RV32I Instruction Set Architecture (ISA)

RTL Design

Digital System Design



---

Main Design Modules

The processor consists of the following Verilog modules:

PC.v – Maintains the Program Counter.

Instruction_Memory.v – Stores and provides instructions.

Register_File.v – Implements the 32-register file.

ALU.v – Performs arithmetic and logical operations.

ALU_Decoder.v – Generates ALU control signals.

Main_Decoder.v – Generates processor control signals.

Sign_Extend.v – Generates immediate values.

Data_Memory.v – Performs load and store operations.

Fetch_Cycle.v – Instruction Fetch stage.

Decode_Cycle.v – Instruction Decode stage.

Execute_Cycle.v – Execute stage.

Memory_Cycle.v – Memory Access stage.

Writeback_Cycle.v – Write Back stage.

Hazard_Unit.v – Detects data hazards and generates stall/flush signals.

Mux.v – Multiplexer modules used throughout the datapath.

PC_Adder.v – Computes PC + 4.

Branch_Adder.v – Computes branch target addresses.

Pipeline_Top.v – Integrates all pipeline stages into the complete processor.



---

Processor Operation

The processor executes instructions using the standard five-stage RISC-V pipeline:

Instruction Fetch (IF) → Instruction Decode (ID) → Execute (EX) → Memory Access (MEM) → Write Back (WB)

The Program Counter fetches instructions from Instruction Memory.

The Decode stage reads operands from the Register File and generates control signals.

The Execute stage performs ALU operations and branch address calculations.

The Memory stage performs load/store operations.

The Write Back stage writes results into the destination register.


Pipeline registers transfer data between stages every clock cycle, allowing multiple instructions to execute simultaneously.


---

Hazard Handling

The processor includes:

Hazard Detection Unit

Detects load-use hazards.

Generates Stall and Flush signals when required.


Data Forwarding Unit

Resolves Read-After-Write (RAW) hazards.

Minimises pipeline stalls by forwarding ALU results from later pipeline stages.



---

Verification

Individual modules were verified using dedicated Verilog testbenches, including:

ALU

ALU Decoder

Main Decoder

Program Counter

Instruction Memory

Data Memory

Register File

Sign Extension

Multiplexers

Hazard Detection Unit

Pipeline Stages


The complete pipelined processor was also verified using a top-level testbench.


---

Final Pipeline Test

The processor was verified using a sequence of RV32I instructions including:

ADDI – Immediate arithmetic operation

ADD – Register arithmetic operation

LW – Load Word

SW – Store Word

BEQ – Conditional Branch


The simulation verifies:

Correct instruction fetching

Proper pipeline stage execution

ALU functionality

Register write-back

Memory read/write operations

Hazard detection

Data forwarding

Pipeline control signals



---

Simulation and Design Results

The repository includes:

Verilog source files

Module-level testbenches

Complete pipeline testbench

Memory initialization file (memfile.hex)

Simulation output logs

GTKWave waveform (pipeline.vcd)

README documentation



---

Pipeline Verification Example

The simulation verifies execution of the following instruction sequence:

addi x5, x0, 5
addi x6, x0, 4
add  x7, x5, x6

Expected Results

Instruction	Expected Output

addi x5, x0, 5	x5 = 5
addi x6, x0, 4	x6 = 4
add x7, x5, x6	x7 = 9


The waveform confirms that instructions progress correctly through the IF, ID, EX, MEM, and WB stages while the Program Counter increments by 4. Pipeline registers, forwarding signals, and write-back control signals operate as expected, demonstrating successful pipelined execution.


---

Project Structure

├── Verilog Source Files
├── Testbench Files
├── Fetch_Cycle.v
├── Decode_Cycle.v
├── Execute_Cycle.v
├── Memory_Cycle.v
├── Writeback_Cycle.v
├── Hazard_Unit.v
├── Pipeline_Top.v
├── memfile.hex
├── pipeline.vcd
├── README.md


---

Author

Developed as part of a Summer Internship Project

Project: Design, Implementation, and Simulation of a 32-bit RISC-V (RV32I) 5-Stage Pipelined Processor using Verilog HDL, Icarus Verilog, and GTKWave.
