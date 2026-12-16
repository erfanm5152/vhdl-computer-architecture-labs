# Lab 9: Basic computer with CPU and RAM

Open `lab9.xpr` in Vivado and use the simulation sources listed in the project. The VHDL modules and benches are in `lab9.srcs`. Select the bench corresponding to the module you want to inspect.

## Problem and solution

Connect a small CPU to initialized RAM using an address bus, a shared data bus, and memory control lines. The CPU fetches instructions and progresses through states that perform accumulator operations, branch handling, memory storage or halt.

## Example waveform

![Simulation waveform for basic computer](simulation.png)

Follow the addresses and read and write controls in the trace of the bundled program. For the documentation capture, the RAM initialization array was represented as a constant in a simulation copy so GHDL could elaborate the bench.
