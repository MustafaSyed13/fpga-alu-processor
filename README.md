**Lab Report (PDF):** [Lab_Report_FPGA_MicroGPU_Core.pdf](docs/Lab_Report_FPGA_MicroGPU_Core.pdf)

# FPGA MicroGPU Core (VHDL / Quartus)

A small processor-style hardware system built in **Intel Quartus** using **VHDL and block diagrams**, where different components work together to process 8-bit data. It includes register units to store inputs, an FSM that steps through control states, decoder logic that selects operations, and an ALU that performs arithmetic and logic functions like addition, subtraction, shifts, rotations, and comparisons. As the FSM changes state, it automatically switches the ALU operation, letting the system cycle through multiple instructions on its own. The full design is connected at the top level and verified using waveform simulation and FPGA compilation.

## What’s inside

- **ALU (8-bit):** arithmetic and logic operations  
- **Decoder logic:** instruction and control decoding  
- **FSM control unit:** sequencing and control signals  
- **Registers:** store input values before ALU processing  
- **Waveform verification:** simulation screenshots included  

## Project Structure

- `vhdl/` → VHDL modules  
- `schematics/` → Quartus block diagram files (`.bdf`)  
- `symbols/` → Quartus symbol files (`.bsf`)  
- `simulation/` → waveform / simulation outputs  
- `images/` → screenshots used in this README  
- `docs/` → lab report PDF  

## Screenshots
### Extra Screenshot
![Extra Screenshot](images/Screenshot_2026-01-24_160836.png)

### Top-Level System Schematic
![Top Level Block Diagram](images/block_diagram.png)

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

1. Open **Intel Quartus**
2. Click **File → Open Project**
3. Select `FPGA_MicroGPU_Core.qpf`
4. Compile the project
5. Run functional simulation to view waveforms

## Tools Used

- Intel Quartus Prime
- VHDL
- Block Diagram / Symbol generation
- Quartus Waveform Editor
