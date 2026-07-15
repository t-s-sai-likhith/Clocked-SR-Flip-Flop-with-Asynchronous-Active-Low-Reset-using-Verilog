# 🔥 Clocked SR Flip-Flop with Asynchronous Active-Low Reset using Verilog HDL

## 📌 Project Overview

This project implements a **Clocked SR (Set-Reset) Flip-Flop** with an **Asynchronous Active-Low Reset** using **Verilog HDL**. The flip-flop updates its output only on the **positive edge of the clock**, while the asynchronous reset clears the output immediately when asserted.

The design was modeled, simulated, and verified using **Xilinx Vivado 2025.2**.

---

# 🚀 Features

- Positive Edge Triggered Operation
- Asynchronous Active-Low Reset
- Hold State Support
- Set and Reset Operations
- Complementary Output (`Q̅`)
- Invalid State Detection (`S = 1, R = 1`)
- Synthesizable RTL Design
- Behavioral Simulation
- RTL Schematic Generation

---

# 🛠️ Tools Used

- Verilog HDL
- Xilinx Vivado 2025.2
- XSim Simulator
- RTL Analysis
- Behavioral Simulation

---

# 📂 Project Structure

```
SR-FlipFlop-Verilog/
│
├── srff.v
├── srff_tb.v
├── waveform.png
├── rtl_schematic.png
├── schematic.png
└── README.md
```

---

# ⚙️ Functional Description

The SR Flip-Flop stores one bit of information and updates its output on the **rising edge** of the clock.

When the asynchronous reset is asserted (`rst = 0`), the output is immediately cleared regardless of the clock signal.

### Truth Table

| Reset | Clock Edge | S | R | Q (Next State) |
|:-----:|:----------:|:-:|:-:|:--------------:|
| 0 | X | X | X | 0 |
| 1 | ↑ | 0 | 0 | Hold Previous State |
| 1 | ↑ | 0 | 1 | 0 |
| 1 | ↑ | 1 | 0 | 1 |
| 1 | ↑ | 1 | 1 | Invalid (X) |

---

# 🧪 Functional Verification

The design was verified using a custom Verilog testbench covering the following conditions:

- Asynchronous Reset
- Hold State
- Set Operation
- Reset Operation
- Invalid State (`S = 1`, `R = 1`)
- Positive Edge Triggering

Simulation results confirm that the SR Flip-Flop behaves correctly for all valid input combinations while indicating the invalid state with an unknown (`X`) output.

---

# 📸 Simulation Results

## Simulation Waveform

![Simulation Waveform](waveform.png)

---

## RTL Schematic

![RTL Schematic](rtl_schematic.png)

---

## Elaborated Design Schematic

![Schematic](schematic.png)

---

# 🔄 Working Principle

```
                 +----------------------------+
      S -------->|                            |
                 |     Clocked SR Flip-Flop   |
Clock ---------> |   (Positive Edge Trigger)  |------> Q
                 |                            |
      R -------->|                            |------> Q̅
                 |                            |
 Reset --------> | Asynchronous Active-Low    |
                 | Reset                      |
                 +----------------------------+
```

---

# 📖 FPGA Design Flow

- Verilog HDL Design Entry
- Behavioral Simulation
- Functional Verification
- RTL Analysis
- RTL Schematic Generation
- Logic Synthesis
- FPGA Implementation (Future Scope)

---

# 🎯 Applications

- Registers
- Shift Registers
- Counters
- Finite State Machines (FSMs)
- Digital Memory Elements
- Control Logic
- FPGA-Based Digital Systems
- Sequential Logic Circuits

---

# 📚 Learning Outcomes

Through this project, I gained practical experience in:

- Sequential Logic Design
- Clocked Flip-Flops
- Asynchronous Reset Design
- Verilog HDL Coding
- RTL Development
- Testbench Creation
- Functional Verification
- RTL Analysis
- Vivado Design Flow

---

# 🚀 Future Enhancements

- Parameterized SR Flip-Flop
- Enable-Controlled SR Flip-Flop
- Synchronous Reset Version
- Scan Flip-Flop for DFT
- Self-Checking SystemVerilog Testbench
- FPGA Hardware Validation

---

# 👨‍💻 Author

**TS Sai Likhith**

Bachelor of Engineering (B.E.)  
Electronics and Communication Engineering (ECE)

### Areas of Interest

- VLSI Design
- RTL Design
- FPGA Design
- Digital IC Design
- Design Verification

---

## ⭐ Support

If you found this project useful, consider giving it a **Star ⭐** on GitHub.
