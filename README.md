
**Lab Report (PDF):** [Lab_Report_FPGA_MicroGPU_Core.pdf](docs/Lab_Report_FPGA_MicroGPU_Core.pdf)

# FPGA MicroGPU Core (VHDL / Quartus)

A small FPGA-oriented “micro GPU / micro-processor” style core built in **Quartus** using **VHDL + block diagrams**.  
Includes an **8-bit ALU**, **decoder logic**, and an **FSM-based control unit**, validated using waveform simulation.

## What’s inside
- **ALU (8-bit)**: arithmetic + logic operations
- **Decoder logic**: instruction / control decoding
- **FSM control unit**: sequencing and control signals
- **Waveform verification**: simulation screenshots included

## Project Structure
- `vhdl/` → VHDL modules
- `schematics/` → Quartus block diagram files (`.bdf`)
- `symbols/` → Quartus symbol files (`.bsf`)
- `simulation/` → waveform / simulation outputs
- `images/` → screenshots used in this README

## Screenshots

### FSM Block (Control Unit)
![FSM Block](images/fsm_block.png)

### ALU Waveforms

**ALU Test 1**  
![ALU Waveform 1](images/alu1_waveform.png)

**ALU Test 2**  
![ALU Waveform 2](images/alu2_waveform.png)

**ALU Test 3**  
![ALU Waveform 3](images/alu3_waveform.png)

## How to Open (Quartus)
1. Open Quartus
2. Load the project: `FPGA_MicroGPU_Core.qpf`
3. Compile and run functional simulation

## Tools
- Intel Quartus
- VHDL
- Block Diagram / Symbol generation
