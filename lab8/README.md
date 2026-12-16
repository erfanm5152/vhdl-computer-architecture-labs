# Lab 8: Divider

Open `lab8.xpr` in Vivado and use the simulation sources listed in the project. The VHDL modules and benches are in `lab8.srcs`. Select the bench corresponding to the module you want to inspect.

## Problem and solution

Expose quotient, remainder and overflow for an eight-bit dividend and a four-bit divisor. The design updates intermediate arithmetic state over clock cycles, so follow the outputs over time after reset.

## Example waveform

![Simulation waveform for divider](simulation.png)

The shown stimulus uses dividend 89 and divisor 9. The mathematical result is quotient 9 and remainder 8. At the end of the displayed archived run, the quotient port shows `0xC` and the remainder port shows `0x8`. This records a case where the quotient differs from the arithmetic reference. Check the division invariant `dividend = divisor × quotient + remainder`. The expected pair gives `9 × 9 + 8 = 89`. The reported pair gives `9 × 12 + 8 = 116`. The remainder falls within the expected range in both cases, so checking the remainder alone would miss the discrepancy.
