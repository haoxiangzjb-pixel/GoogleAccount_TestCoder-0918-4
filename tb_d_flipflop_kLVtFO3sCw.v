// Testbench for D-FlipFlop module
module tb_d_flipflop;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Output
    wire q;

    // Instantiate the D-FlipFlop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        reset = 0;
        
        // Test sequence
        #10;
        d = 1;           // Set D to 1
        #10;
        d = 0;           // Set D to 0
        #10;
        d = 1;           // Set D to 1
        #10;
        reset = 1;       // Apply reset
        #10;
        reset = 0;       // Remove reset
        #10;
        d = 1;           // Set D to 1
        #10;
        d = 0;           // Set D to 0
        #20;
        
        // End simulation
        $display("Test completed");
        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
    end

endmodule