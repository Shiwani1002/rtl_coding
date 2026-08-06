# Universal Shift Register using Verilog HDL

A synthesizable **Universal Shift Register** implemented in Verilog HDL. The design supports multiple operating modes including parallel loading, left shifting, right shifting, and data hold operation, making it a versatile sequential circuit for digital systems and FPGA/ASIC applications.

---

## Features

- 4-bit Universal Shift Register
- Parallel Data Loading
- Left Shift Operation
- Right Shift Operation
- Hold (No Change) Mode
- Synchronous Operation
- Synthesizable RTL Design
- Functional Verification using Verilog Testbench

---

## Design Overview

A universal shift register is a sequential circuit capable of performing multiple data movement operations within a single hardware module. Depending on the control inputs, the register can:

- Retain the current data
- Shift data one bit to the left
- Shift data one bit to the right
- Load new parallel data

The design is implemented using edge-triggered flip-flops and multiplexing logic controlled by a mode selection signal.

---

## Operating Modes

| Mode | Operation |
|------|-----------|
| 00 | Hold Current Data |
| 01 | Shift Right |
| 10 | Shift Left |
| 11 | Parallel Load |

---

## Block Diagram

```
                 +------------------------+
                 |   Control Logic        |
                 +-----------+------------+
                             |
                             v
                +--------------------------+
                | Universal Shift Register |
                +------------+-------------+
                             |
                             v
                        Register Output
```

---

## Directory Structure

```
Universal-Shift-Register/
│
├── rtl/
│   └── universal_shift_register.v
│
├── tb/
│   └── universal_shift_register_tb.v
│
├── waveforms and outputs/
│   └── as screennsho.png
│
├── README.md
└── LICENSE
```

---

## Inputs

| Signal | Description |
|---------|-------------|
| clk | System Clock |
| rst | Reset |
| mode | Operation Selection |
| data_in | Parallel Input Data |
| serial_in_left | Serial Input for Left Shift |
| serial_in_right | Serial Input for Right Shift |

---

## Outputs

| Signal | Description |
|---------|-------------|
| q | Register Output |

---

## Functional Verification

The design was verified through simulation using a dedicated Verilog testbench.

The following test cases were validated:

- Reset functionality
- Hold operation
- Parallel data loading
- Left shift operation
- Right shift operation
- Multiple consecutive shifts
- Mode switching
- Sequential clock operation

---

## Simulation Results

Simulation confirms correct implementation of:

- Parallel data loading
- Bidirectional shifting
- Hold functionality
- Reset operation
- Mode transitions
- Clock synchronization

---

## Tools Used

- Verilog HDL
- EDA Playground
- Git
- GitHub

---

## Applications

- Digital System Design
- Sequential Circuit Design
- FPGA Prototyping
- Data Storage and Transfer
- VLSI Design Projects

---

## Future Improvements

- Parameterizable register width
- Arithmetic shift operations
- Rotate left/right functionality
- Enable control signal
- FPGA implementation and timing analysis

---

## Author

**Shiwani Chaubey**

B.Tech, Electronics and Communication Engineering

National Institute of Technology Patna

