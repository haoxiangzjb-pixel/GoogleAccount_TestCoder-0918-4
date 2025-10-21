// Testbench for D Flip-Flop
`timescale 1ns/1ps

module testbench_dff;
    
    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Output
    wire q;
    
    // Instantiate the D Flip-Flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end
    
    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        reset = 0;
        
        // Test different input values
        #15;
        d = 1;
        #10;
        
        d = 0;
        #10;
        
        d = 1;
        #10;
        
        d = 0;
        #10;
        
        // Apply reset again
        reset = 1;
        #10;
        
        reset = 0;
        d = 1;
        #10;
        
        // End simulation
        #20;
        $finish;
    end
    
    // Monitor signals
    initial begin
        $monitor("Time: %t, Reset: %b, D: %b, Q: %b", $time, reset, d, q);
    end
    
    // Write VCD file for waveform viewing
    initial begin
        $dumpfile("testbench_dff.vcd");
        $dumpvars(0, testbench_dff);
    end

endmodule