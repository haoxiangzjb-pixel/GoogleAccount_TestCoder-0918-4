// Testbench for D Flip-Flop
module dff_testbench;
  reg clk, reset, d;
  wire q, q_bar;

  // Instantiate the D Flip-Flop module
  // Assuming the DFF module is named 'dff' with inputs clk, reset, d and outputs q, q_bar
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clock every 5 time units
  end

  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    #10;
    
    // Release reset and test
    reset = 0;
    #10;
    
    // Test different input values
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    d = 1;
    #20;
    
    // Test reset functionality
    reset = 1;
    #10;
    
    reset = 0;
    d = 1;
    #20;
    
    // Finish simulation
    $finish;
  end

  // Monitor outputs
  initial begin
    $monitor("Time=%0t, CLK=%b, RESET=%b, D=%b, Q=%b, Q_BAR=%b", $time, clk, reset, d, q, q_bar);
  end
endmodule