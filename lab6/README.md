# Lab 6: Shift registers and multiplexing

Open `lab6.xpr` in Vivado and use the simulation sources listed in the project. The VHDL modules and benches are in `lab6.srcs`. Select the bench corresponding to the module you want to inspect.

## Problem and solution

Store four bits and route the next state through per-bit multiplexers. The control signals select hold, shifters, parallel load, or reset behavior. D flip-flops latch the selected value at the clock edge.

## Example waveform

![Simulation waveform for shift register](simulation.png)

The original bench applies a parallel word of `1001` and then exercises shifts and reset. Compare `paraller`, `load`, `l`, `r` and the live `q` bus.
