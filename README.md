# 9-Bit Multi-Cycle Processor | SystemVerilog
 
## Project Overview
 
A custom 9-bit multi-cycle processor designed using SystemVerilog, integrating FSM-based control logic, instruction decoding, register-transfer operations, arithmetic datapath processing, and one-hot bus multiplexing.
 
The processor follows a modular RTL architecture with separate control and datapath components, supporting arithmetic and data movement instructions across eight general-purpose registers.
 
## Processor Specifications
 
| Parameter | Specification |
|-----------|---------------|
| Design Language | SystemVerilog |
| Architecture | Multi-Cycle Processor |
| Datapath Width | 9 Bits |
| Instruction Width | 9 Bits |
| General-Purpose Registers | 8 (R0–R7) |
| Internal Registers | A, G, IR |
| Arithmetic Operations | Addition, Subtraction |
| Control Architecture | FSM-Based |
| Execution States | T0, T1, T2, T3 |
| Register Selection | 3-to-8 Decoder |
| Bus Architecture | 10-to-1 One-Hot Multiplexer |
| Reset | Active-High Asynchronous Reset |
 
## Processor Microarchitecture
 
The processor consists of the following functional blocks:
 
### 1. Arithmetic Unit (AddSub)
- 9-bit combinational arithmetic datapath.
- Supports binary addition and subtraction.
- Operation selection through a single-bit control signal.
- Fixed-width arithmetic with modulo-512 result behavior.
 
### 2. Register Selection Decoder (Dec3x8)
- 3-to-8 combinational decoder.
- One-hot register selection.
- Enable-controlled register decoding.
- Supports eight general-purpose registers.
 
### 3. Datapath Multiplexer (MuxSel)
- 10-to-1 combinational multiplexer.
- 9-bit datapath selection.
- One-hot control encoding.
- Selects R0–R7, G, or external Din.
- Shared internal data routing.
 
### 4. Register Unit (Register)
- 9-bit sequential register.
- Positive-edge-triggered data loading.
- Active-high asynchronous reset.
- Enable-controlled register updates.
- Data retention when disabled.
 
### 5. Processor Control Unit
- Four-state FSM architecture.
- Instruction decoding and control signal generation.
- Register-transfer sequencing.
- Arithmetic operation control.
- Run-controlled execution.
- Instruction completion indication.
 
## Instruction Format
 
The processor uses a 9-bit instruction format:
 
| Instruction Field | Bit Range | Description |
|-------------------|-----------|-------------|
| Opcode | IR[8:6] | Instruction Selection |
| X Register | IR[5:3] | Register X Address |
| Y Register | IR[2:0] | Register Y Address |
 
## Supported Instructions
 
| Opcode | Instruction | Description |
|--------|-------------|-------------|
| 000 | MOV Rx, Ry | Register-to-register transfer |
| 001 | MVI Rx, Din | Immediate data loading |
| 010 | ADD Rx, Ry | Register addition |
| 011 | SUB Rx, Ry | Register subtraction |
 
## FSM Control Architecture
 
The processor uses four execution states:
 
- **T0:** Idle and instruction execution initialization.
- **T1:** Instruction processing and operand selection.
- **T2:** Register transfer or arithmetic execution.
- **T3:** Result selection and instruction completion.
 
State transitions are controlled through sequential and combinational FSM logic.
 
## RTL Modules
 
| Module | Function |
|--------|----------|
| Processor.sv | Top-level processor and control unit |
| AddSub.sv | Arithmetic addition/subtraction unit |
| Dec3x8.sv | Register selection decoder |
| MuxSel.sv | One-hot datapath multiplexer |
| Register.sv | Clock-enabled 9-bit register |
| tb_Processor.sv | Processor simulation testbench |
 
## Functional Simulation
 
The SystemVerilog testbench applies directed instruction stimuli to exercise:
 
- Immediate data loading.
- Register-to-register transfers.
- Arithmetic addition.
- Arithmetic subtraction.
- FSM state transitions.
- Register selection and datapath routing.
- Instruction completion signaling.
 
### Simulation Environment
 
- HDL: SystemVerilog
- Simulator: ModelSim
- Clock Period: 10 ns
- Verification Approach: Directed Functional Simulation
 
### Internal Signals Monitored
 
- General-purpose registers R0–R7.
- Instruction Register (IR).
- Arithmetic Operand Register (A).
- Arithmetic Result Register (G).
- Arithmetic Unit Output (Gin).
- Internal Multiplexer Output.
- FSM Current State and Next State.
- Processor Bus and Done signal.
 
## RTL Design Concepts
 
- Processor Microarchitecture
- Multi-Cycle FSM Design
- Control Path and Datapath Partitioning
- Instruction Decoding
- Register Transfer Logic
- Arithmetic Datapath Design
- One-Hot Register Selection
- Bus Multiplexing
- Sequential and Combinational Logic
- Modular RTL Design
- SystemVerilog Functional Simulation
- RTL Debugging
 
## Repository Structure
 
Project_SimpleProcessor/
├── rtl/
│   ├── Processor.sv
│   ├── AddSub.sv
│   ├── Dec3x8.sv
│   ├── MuxSel.sv
│   └── Register.sv
├── tb/
│   └── tb_Processor.sv
├── waveforms/
│   └── processor_waveform.png
└── README.md
 
## Design Status
 
The project includes the processor RTL and a directed simulation
testbench covering four instruction types.
 
The current testbench uses hierarchical signal monitoring for
functional debugging. Automated instruction-level result checking,
assertions, and comprehensive regression coverage are not yet implemented.
 
## Future Enhancements
 
- Self-checking instruction-level testbench.
- SystemVerilog assertions for control signals and FSM transitions.
- Additional arithmetic and logical instructions.
- Instruction execution handshake improvements.
- Parameterized datapath architecture.
- Functional coverage and regression testing.
- RTL synthesis and timing analysis.
.








AI-generated content may be incorrect
