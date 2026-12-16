# Lab 4: Ripple, carry-save, and carry-lookahead adders

Open `lab4.xpr` in Vivado and use the simulation sources listed in the project. The VHDL modules and benches are in `lab4.srcs`. Select the bench corresponding to the module you want to inspect.

## Problem and solution

Compare how the sum is built when the carry is passed from bit to bit, deferred by a carry-save stage, or calculated from propagate and generate signals. The three variants expose their arithmetic results through dedicated benches.

## Example waveform

![Simulation waveform for adder architectures](simulation.png)

The carry-lookahead bench's final inputs are hexadecimal `F` and `9`. The five-bit sum in the waveform is `0x18`, which equals 15 + 9.
