module digital_controller (
    input wire reset,
    input wire enable,
    input wire input_a,
    input wire input_b,
    output wire controller_output
);

assign controller_output = (~reset) & enable & input_a & input_b;

endmodule