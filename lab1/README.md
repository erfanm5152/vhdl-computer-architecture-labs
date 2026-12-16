# Lab 1: Basic gates and adders

Open `lab1.xpr` in Vivado and use the simulation sources listed in the project. The VHDL modules and benches are in `lab1.srcs`. Select the bench corresponding to the module you want to inspect.

## Problem and solution

Build arithmetic from basic gates. A half adder combines two bits with XOR and AND. Two half-adder stages and an OR gate combine the input bits and carry-in into a sum and carry-out.

## Example waveform

![Simulation waveform for gates and full adder](simulation.png)

Use the waveform to compare the three inputs with the observed sum and carry. For the displayed final input with carry-in 1 and the other inputs 0, the sum is 1 and carry-out is 0.
