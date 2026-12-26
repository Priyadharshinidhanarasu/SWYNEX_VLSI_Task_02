module digital_controller_tb;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire controller_output;

digital_controller uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .controller_output(controller_output)
);

initial begin

    $monitor("Time=%0t Reset=%b Enable=%b A=%b B=%b Output=%b",
             $time, reset, enable, input_a, input_b, controller_output);

    // Test 1: Normal case
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;

    // Test 2: Enable disabled
    reset = 0;
    enable = 0;
    input_a = 1;
    input_b = 1;
    #10;

    // Test 3: Reset enabled
    reset = 1;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;

    // Test 4: Input A disabled
    reset = 0;
    enable = 1;
    input_a = 0;
    input_b = 1;
    #10;

    // Test 5: Input B disabled
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 0;
    #10;
    //Test 6:Missing Input
    reset = 0;
    enable = 1;
    input_a = 1'bx;
    input_b = 1;
    #10;
    
    //Test7: Constraint Violation
    reset = 0;
    enable = 1;
    input_a = 1'bz;
    input_b = 1;
    #10;
    

    $finish;
end

endmodule