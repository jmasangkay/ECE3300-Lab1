# ECE 3300 Lab 1 - Multiplier and Simple Calculator

## Overview

This lab implements a 4-bit carry-save array multiplier and a simple calculator using Verilog on the Nexys A7-100T FPGA board.

The calculator performs:

- Addition
- Subtraction
- Multiplication

The Nexys A7 switches are used for the inputs and operation selection, while the LEDs display the result.

---

## Verilog Files

The main design and testbench files for this lab are:

- `mq_4bit.v`
- `csa_multiplier.v`
- `csa_multiplier_tb.v`
- `mux_2x1_8bit.v`
- `simple_calc.v`
- `Nexys-A7-100T-Master.xdc`

---

## Part 1 - Carry-Save Array Multiplier

The multiplier takes two 4-bit unsigned inputs:

- `m[3:0]`
- `q[3:0]`

and produces an 8-bit product:

- `p[7:0]`

The multiplier uses four partial-product generators and twelve full adders arranged as a carry-save array.

---

## Simulation Testbench

The `csa_multiplier_tb.v` testbench was used to verify the multiplier in Vivado Behavioral Simulation.

The required test cases were:

| m | q | Expected Product |
|---:|---:|---:|
| 0 | 10 | 0 |
| 5 | 5 | 25 |
| 9 | 5 | 45 |
| 12 | 13 | 156 |
| 15 | 10 | 150 |

The signals `m`, `q`, and `p` were displayed using **Unsigned Decimal** radix.

### Simulation Waveform

![Simulation Waveform](Simulation/Screenshot%202026-12-09%20213111.png)

---

## Part 2 - Simple Calculator

The calculator combines three main blocks:

1. `adder_subtractor`
2. `csa_multiplier`
3. `mux_2x1_8bit`

The `op_sel` switches determine which operation is performed.

| op_sel | Operation |
|:---:|---|
| `00` | Addition |
| `01` | Subtraction |
| `10` | Multiplication |
| `11` | Multiplication |

---

## Board Connections

| Signal | Nexys A7 |
|---|---|
| `x[3:0]` | SW3-SW0 |
| `y[3:0]` | SW7-SW4 |
| `op_sel[1:0]` | SW15-SW14 |
| `result[7:0]` | LED7-LED0 |
| `carry_out` | LED14 |
| `overflow` | LED15 |

---

## Part 2 Block Diagram

The following diagram shows the connections between the adder/subtractor, carry-save multiplier, and 8-bit multiplexer.

![Part 2 Block Diagram](Diagram/Lab1%20-%20Part2%20diagram.png)

---

## Board Testing

The calculator was programmed onto the Nexys A7-100T and tested using the onboard switches and LEDs.

Tests included:

- Addition
- Subtraction
- Negative subtraction
- Multiplication
- Carry-out
- Overflow

---

## Board Demonstration Video

[Click here to view the Nexys A7 board demonstration](https://drive.google.com/file/d/1cGkcr54bWeNR6Lx3L79xKYOn5Nm6sO6D/view?usp=drivesdk)
