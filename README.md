# Morse Code Generator using Verilog HDL

## Overview

This project implements a Morse Code Generator on an FPGA using Verilog HDL. The system converts alphanumeric characters (A–Z and 0–9) into their corresponding Morse code sequences and transmits them through an LED. A seven-segment display simultaneously shows the selected character.

The project demonstrates the implementation of digital logic concepts such as finite state machines (FSM), clock division, combinational logic, and FPGA-based hardware design.

---

## Features

- Supports all uppercase letters (A–Z)
- Supports digits (0–9)
- Morse code generation using LED output
- Seven-segment display for character indication
- 26-bit clock divider for timing control
- Finite State Machine (FSM) based implementation
- Look-Up Table (LUT) for Morse code storage
- Implemented and tested on FPGA

---

## Hardware Used

- FPGA Development Board
- 50 MHz System Clock
- Seven-Segment Display
- On-board LEDs

---

## Software Used

- Intel Quartus Prime
- ModelSim
- Verilog HDL

---

## Project Architecture

```
Character Input
       │
       ▼
Morse Code LUT
       │
       ▼
Clock Divider
       │
       ▼
Finite State Machine
       │
 ┌─────┴─────┐
 ▼           ▼
LED      Seven-Segment Display
```

---

## Working

1. A 6-bit input is provided to select a character.
2. The Look-Up Table retrieves the corresponding Morse code pattern.
3. The clock divider generates timing pulses suitable for human observation.
4. The FSM controls the duration of dots, dashes, and character gaps.
5. Morse code is transmitted through the LED while the selected character is displayed on the seven-segment display.

---

## Project Structure

```
Morse-Code-Generator/
│
├── src/
│   └── mc2.v
│
├── images/
│   ├── Block_Diagram.png
│   ├── Flowchart.png
│   ├── RTL_View.png
│   └── Technology_Map.png
│
├── docs/
│   └── FPGA_Morse_Code_Report.pdf
│
├── README.md
└── .gitignore
```

---

## Results

- Successfully generated Morse code for letters (A–Z) and digits (0–9)
- Functional simulation completed
- RTL synthesis verified
- Hardware implementation tested successfully
- Seven-segment display correctly indicates the selected character

---

## Learning Outcomes

Through this project, I gained hands-on experience with:

- Verilog HDL programming
- FPGA design flow
- Finite State Machine (FSM) design
- Clock divider implementation
- Look-Up Table (LUT) design
- RTL synthesis and hardware verification
- Digital system design using Quartus Prime

---

## Future Improvements

- Adjustable Morse transmission speed
- LCD display support
- UART communication
- Audio buzzer output
- PS/2 keyboard input
- Single-transmission mode

---

## Documentation

A detailed project report is available in the **docs/** folder.

---

## Author

**Mahek Patel**

B.Tech Electronics & Communication Engineering

Nirma University
