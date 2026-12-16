# Lab 7: RAM and ROM

Open `lab7.xpr` in Vivado and use the simulation sources listed in the project. The VHDL modules and benches are in `lab7.srcs`. Select the bench corresponding to the module you want to inspect.

## Problem and solution

Distinguish fixed lookup from writable storage. ROM returns data for an address in a predefined table. The RAM interface uses an address and read and write controls to transfer data on its shared bus.

## Example waveform

![Simulation waveform for ram and rom](simulation.png)

The [RAM bench](lab7.srcs/sim_1/new/test_ram.vhd) changes its controls between rising edges. Use the rising clock edge for each comparison. The [four-word RAM](lab7.srcs/sim_1/new/ram4.vhd) loads `0, 1, 2, 3` on reset. The bench then reads address 1 at 30 ns, leaving `0x1` on the shared data bus. It never independently drives a new write value, so the write at 50 ns stores that retained `0x1` at address 2. The read at 110 ns returns `0x1` from address 2 and the next read at 130 ns returns the original `0x3` from address 3.

The separate [ROM bench](lab7.srcs/sim_1/new/test_rom.vhd) walks addresses 0 through 3 with a rising-edge lookup. [The ROM table](lab7.srcs/sim_1/new/rom.vhd) gives the expected sequence `0x2, 0x6, 0x5, 0xD`.
