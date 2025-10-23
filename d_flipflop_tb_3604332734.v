// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  
  // D Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instantiate the D Flip-Flop module
  // Note: You'll need to have the actual DFF module defined elsewhere
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5ns (10ns period)
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles with reset active
    #20;
    
    // Deassert reset
    reset = 0;
    
    // Apply various test patterns
    #15 d = 1;     // Set D to 1
    #20 d = 0;     // Set D to 0
    #20 d = 1;     // Set D to 1
    #20 d = 0;     // Set D to 0
    #20 d = 1;     // Set D to 1
    
    // Test reset functionality
    #10 reset = 1; // Assert reset
    #15 reset = 0; // Deassert reset
    #10 d = 0;     // Set D to 0
    #20 d = 1;     // Set D to 1
    
    // End simulation
    #30 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b RESET: %b D: %b Q: %b Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end
  
  // Write VCD file for waveform viewing
  initial begin
    $dumpfile("dff_testbench.vcd");
    $dumpvars(0, dff_testbench);
  end
  
endmodule