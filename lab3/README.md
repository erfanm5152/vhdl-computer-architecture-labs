# Lab 3: Flip-flops, counters, and sequence detectors

Open `lab3.xpr` in Vivado and use the simulation sources listed in the project. The VHDL modules and benches are in `lab3.srcs`. Select the bench corresponding to the module you want to inspect.

## Problem and solution

Store state across clock edges with D and T flip-flops, build a ripple counter and recognize bit patterns in a serial stream. The detector's states represent the portion of the desired pattern seen so far, while new bits advance or fall back to a shorter matching prefix.

## Example waveform

![Simulation waveform for sequential logic and pattern detection](simulation.png)

Follow `input` at the active clock edges and check the `output` pulses in the `1101` detector. Other included benches cover the flip-flops, counter and two-pattern detector.
