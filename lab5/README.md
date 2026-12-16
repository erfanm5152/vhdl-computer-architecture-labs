# Lab 5: Array, regular, and carry-save multipliers

Open `lab5.xpr` in Vivado and use the simulation sources listed in the project. The VHDL modules and benches are in `lab5.srcs`. Select the bench corresponding to the module you want to inspect.

## Problem and solution

Build an integer product from AND-generated partial products. The regular, array and carry-save variants assemble shifted partial terms with different arrangements of adders. Each design exposes the full product width for the two operands.

## Example waveform

![Simulation waveform for multiplier architectures](simulation.png)

The regular multiplier bench ends at `0xF × 0xA`. Its product bus shows `0x96`, or 150 in decimal.
