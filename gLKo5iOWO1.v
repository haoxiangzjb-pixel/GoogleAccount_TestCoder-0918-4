// Testbench for D-FlipFlop module
`timescale 1ns/1ps

module d_flipflop_tb;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D-FlipFlop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end

    // Test sequence
    initial begin
        // Initialize
        $display("Starting D-FlipFlop testbench");
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", $time, reset, d, q, q_bar);
        
        // Initialize signals
        reset = 1;
        d = 0;
        #10;
        
        // Release reset
        reset = 0;
        #10;
        
        // Test data input
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        // Test reset
        reset = 1;
        #10;
        
        reset = 0;
        #20;
        
        // End simulation
        $display("Testbench completed");
        $finish;
    end

endmodule