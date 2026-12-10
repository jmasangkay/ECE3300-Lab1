# ECE 3300 Lab 1 - Multiplier and Simple Calculator

## Overview

This lab implements a 4-bit carry-save array multiplier and a simple calculator using Verilog on the Nexys A7 FPGA board.

The calculator can perform:

- Addition
- Subtraction
- Multiplication

The switches on the Nexys A7 are used for the inputs and operation selection, while the LEDs display the result.

## Files

- `mq_4bit.v`
- `csa_multiplier.v`
- `csa_multiplier_tb.v`
- `mux_2x1_8bit.v`
- `simple_calc.v`
- Constraint file

## Board Controls

| Signal | Board |
|---|---|
| x[3:0] | SW3-SW0 |
| y[3:0] | SW7-SW4 |
| op_sel[1:0] | SW15-SW14 |
| result[7:0] | LED7-LED0 |
| carry_out | LED14 |
| overflow | LED15 |

## Operations

| op_sel | Operation |
|---|---|
| 00 | Addition |
| 01 | Subtraction |
| 10 | Multiplication |
| 11 | Multiplication |

## Simulation

The carry-save multiplier was tested using Behavioral Simulation in Vivado.

![Simulation Waveform](simulation.png)(https://github.com/jmasangkay/ECE3300-Lab1/blob/main/Simulation/Screenshot%202026-12-09%20213111.png)

The required test cases were:

| m | q | Product |
|---|---|---|
| 0 | 10 | 0 |
| 5 | 5 | 25 |
| 9 | 5 | 45 |
| 12 | 13 | 156 |
| 15 | 10 | 150 |

## Calculator Block Diagram

![Calculator Block Diagram](block_diagram.png)(https://github.com/jmasangkay/ECE3300-Lab1/blob/main/Diagram/Lab1%20-%20Part2%20diagram.png)

## Board Demonstration

The calculator was programmed and tested on the Nexys A7 FPGA board.

[Click here to view the board demonstration video](https://drive.google.com/file/d/1cGkcr54bWeNR6Lx3L79xKYOn5Nm6sO6D/view?usp=drivesdk)
