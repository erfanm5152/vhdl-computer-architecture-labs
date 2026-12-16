# Lab 7: RAM and ROM

Open `lab7.xpr` in Vivado and use the simulation sources listed in the project. The VHDL modules and benches are in `lab7.srcs`. Select the bench corresponding to the module you want to inspect.

## Problem and solution

Distinguish fixed lookup from writable storage. ROM returns data for an address in a predefined table. The RAM interface uses an address and read and write controls to transfer data on its shared bus.

## Example waveform

![Simulation waveform for ram and rom](simulation.png)

In the RAM bench, follow the address, the bus value and the read and write controls. The folder also contains a separate ROM test bench.
