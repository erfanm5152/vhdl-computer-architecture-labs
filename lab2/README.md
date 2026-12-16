# Lab 2: Encoders, multiplexers, and comparators

Open `lab2.xpr` in Vivado and use the simulation sources listed in the project. The VHDL modules and benches are in `lab2.srcs`. Select the bench corresponding to the module you want to inspect.

## Problem and solution

Convert between one-hot lines and binary codes, route a selected input and compare two words. The decoder generates a selected line, the encoder returns its index, and the comparator combines bit decisions. In the multiplexer, a two-bit selector chooses one of four data inputs.

## Example waveform

![Simulation waveform for encoding, multiplexing, and comparison](simulation.png)

The figure shows the multiplexer testbench. Compare the output `o` with the data bit selected by `s`. Separate benches exercise the encoder, decoder and two comparator widths.
