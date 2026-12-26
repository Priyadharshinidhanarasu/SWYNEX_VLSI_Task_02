SWYNEX VLSI Internship – Task 02

Digital Controller using Verilog

1. Project Description

This project implements a simple digital controller using Verilog HDL. The design controls the output based on reset, enable, input_a, and input_b signals.

2. Input and Output Signals

- reset – Reset control input
- enable – Enable control input
- input_a – First data input
- input_b – Second data input
- controller_output – Final output

3. Logic Expression

"controller_output = (~reset) & enable & input_a & input_b"

4. Tools Used

- Xilinx Vivado
- Verilog HDL
- Behavioral Simulation

5. Validation

Three validation categories were tested:

- T01 – Normal Input
- T02 – Missing / Empty Input (X simulation)
- T03 – Constraint Violation (Z simulation)

The observed waveform results were compared with expected results and recorded in validation-template.csv.

6. Synthesis and Implementation

Synthesis and implementation completed successfully.

7. Resource Utilization

- Slice LUTs: 1
- LUT as Logic: 1
- Slice Registers: 0

8. Assumptions and Limitations

- Inputs are expected to be binary values (0 or 1) during normal operation.
- X and Z values were used only for simulation-based validation.
- No physical hardware implementation was performed.
- No user timing constraints were specified.

9. Conclusion

The digital controller was implemented and tested successfully using Verilog HDL and Xilinx Vivado. Behavioral simulation, synthesis, implementation, and validation were completed.