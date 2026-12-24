# Altrion VLSI Week 1 Project
## Full Adder and 4-bit Ripple Carry Adder (RCA)

### Objective
To design a 1-bit Full Adder and a 4-bit Ripple Carry Adder using Verilog HDL, then verify the design through simulation.

### Tools
- EDA Playground
- Icarus Verilog
- EPWave

### Files
- `design.sv` — Full Adder and 4-bit Ripple Carry Adder RTL modules
- `testbench.sv` — Testbench that checks all 512 input combinations
- `waveform/` — Add your EPWave waveform screenshot here

### Design equations
Full Adder:
- Sum = A XOR B XOR Cin
- Cout = (A AND B) OR (A AND Cin) OR (B AND Cin)

The 4-bit RCA connects four Full Adder stages in series. Each stage's carry output is connected to the next stage's carry input.

### Simulation steps
1. Open EDA Playground.
2. Select Icarus Verilog as the simulator.
3. Paste `design.sv` into the Design editor.
4. Paste `testbench.sv` into the Testbench editor.
5. Click Run.
6. Confirm the log displays `ALL 512 TESTS PASSED!`.
7. Open EPWave and add the signals to the waveform view.
8. Save a screenshot of the waveform and place it in the `waveform/` folder.

### Expected result
The combined output `{cout, sum}` should equal the 5-bit result of `a + b + cin` for every tested input combination.

### Project status
RTL and exhaustive testbench are provided. Add your own EPWave screenshot and personal details before submitting.

### Author
Name: ____________________
Course / Batch: ____________________
Date: ____________________
