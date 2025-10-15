// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input clk,           // System clock
    input reset,         // System reset
    output reg [2:0] NS_light,  // North-South lights (Red, Yellow, Green)
    output reg [2:0] EW_light   // East-West lights (Red, Yellow, Green)
);

    // Light control bits
    parameter RED = 2'b10;
    parameter YELLOW = 2'b01;
    parameter GREEN = 2'b00;
    
    // Define states for the FSM
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,     // North-South Green, East-West Red
              NS_YELLOW = 3'b010,    // North-South Yellow, East-West Red
              EW_GREEN = 3'b011,     // North-South Red, East-West Green
              EW_YELLOW = 3'b100;    // North-South Red, East-West Yellow
    
    reg [2:0] current_state, next_state;
    
    // Timer for controlling light durations
    reg [23:0] timer;  // 24-bit timer for longer durations
    parameter NS_GREEN_TIME = 24'd5000000;  // 5 seconds at 10MHz
    parameter YELLOW_TIME = 24'd2000000;    // 2 seconds at 10MHz
    parameter EW_GREEN_TIME = 24'd5000000;  // 5 seconds at 10MHz
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end
    
    // Timer logic
    always @(posedge clk or posedge reset) begin
        if (reset)
            timer <= 24'd0;
        else if (current_state == next_state)  // Hold timer when transitioning
            timer <= timer + 24'd1;
        else
            timer <= 24'd0;
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            
            NS_GREEN: 
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
                    
            NS_YELLOW:
                if (timer >= YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
                    
            EW_GREEN:
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
                    
            EW_YELLOW:
                if (timer >= YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
                    
            default: next_state = IDLE;
        endcase
    end
    
    // Output logic - control the lights based on current state
    always @(*) begin
        case (current_state)
            IDLE: begin
                NS_light = {RED, 1'b0};    // North-South: Red
                EW_light = {RED, 1'b0};    // East-West: Red
            end
            
            NS_GREEN: begin
                NS_light = {GREEN, 1'b0};  // North-South: Green
                EW_light = {RED, 1'b0};    // East-West: Red
            end
            
            NS_YELLOW: begin
                NS_light = {YELLOW, 1'b0}; // North-South: Yellow
                EW_light = {RED, 1'b0};    // East-West: Red
            end
            
            EW_GREEN: begin
                NS_light = {RED, 1'b0};    // North-South: Red
                EW_light = {GREEN, 1'b0};  // East-West: Green
            end
            
            EW_YELLOW: begin
                NS_light = {RED, 1'b0};    // North-South: Red
                EW_light = {YELLOW, 1'b0}; // East-West: Yellow
            end
            
            default: begin
                NS_light = {RED, 1'b0};    // North-South: Red
                EW_light = {RED, 1'b0};    // East-West: Red
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] NS_light;
    wire [2:0] EW_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period = 100MHz, but we'll slow down for simulation
    end
    
    // Stimulus
    initial begin
        $display("Time, NS_Light, EW_Light");
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #1000000;  // Run for 100ms
        
        $finish;
    end
    
    // Monitor outputs
    always @(posedge clk) begin
        $display("%0t ns: NS=(%b), EW=(%b)", $time, NS_light, EW_light);
    end
    
endmodule