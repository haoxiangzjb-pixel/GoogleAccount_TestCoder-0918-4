// Traffic Light Controller using Finite State Machine
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] NS_light,  // North-South light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] EW_light   // East-West light: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light FSM
    typedef enum reg [2:0] {
        NS_GREEN  = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN  = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW = 3'b011   // North-South Red, East-West Yellow
    } state_t;
    
    state_t current_state, next_state;
    
    // Timer for controlling state duration
    reg [23:0] counter;  // 24-bit counter for longer timing
    parameter NS_GREEN_TIME  = 24'd50000000;  // 50 million cycles for NS Green (approx 1 second with 50MHz clock)
    parameter NS_YELLOW_TIME = 24'd10000000;  // 10 million cycles for NS Yellow
    parameter EW_GREEN_TIME  = 24'd50000000;  // 50 million cycles for EW Green
    parameter EW_YELLOW_TIME = 24'd10000000;  // 10 million cycles for EW Yellow
    
    // State register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end else begin
            if (counter < NS_GREEN_TIME && current_state == NS_GREEN) begin
                counter <= counter + 1;
            end else if (counter < NS_YELLOW_TIME && current_state == NS_YELLOW) begin
                counter <= counter + 1;
            end else if (counter < EW_GREEN_TIME && current_state == EW_GREEN) begin
                counter <= counter + 1;
            end else if (counter < EW_YELLOW_TIME && current_state == EW_YELLOW) begin
                counter <= counter + 1;
            end else begin
                // Time elapsed, move to next state
                current_state <= next_state;
                counter <= 24'd0;
            end
        end
    end
    
    // Next state logic
    always_comb begin
        case(current_state)
            NS_GREEN:  next_state = NS_YELLOW;
            NS_YELLOW: next_state = EW_GREEN;
            EW_GREEN:  next_state = EW_YELLOW;
            EW_YELLOW: next_state = NS_GREEN;
            default:   next_state = NS_GREEN;
        endcase
    end
    
    // Output logic - set light values based on current state
    always_comb begin
        case(current_state)
            NS_GREEN: begin
                NS_light = 3'b001;  // Green ON
                EW_light = 3'b100;  // Red ON
            end
            NS_YELLOW: begin
                NS_light = 3'b010;  // Yellow ON
                EW_light = 3'b100;  // Red ON
            end
            EW_GREEN: begin
                NS_light = 3'b100;  // Red ON
                EW_light = 3'b001;  // Green ON
            end
            EW_YELLOW: begin
                NS_light = 3'b100;  // Red ON
                EW_light = 3'b010;  // Yellow ON
            end
            default: begin
                NS_light = 3'b100;  // Default: Red for NS
                EW_light = 3'b100;  // Default: Red for EW
            end
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] NS_light;
    wire [2:0] EW_light;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 10ns period (100MHz clock for simulation)
    end
    
    // Stimulus
    initial begin
        reset = 1;
        #50;
        reset = 0;
        
        // Run for several cycles to observe state transitions
        #1000000;  // Run for 1ms of simulation
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t ns | State: %b | NS Light: R=%b Y=%b G=%b | EW Light: R=%b Y=%b G=%b", 
                 $time, uut.current_state, 
                 NS_light[2], NS_light[1], NS_light[0],
                 EW_light[2], EW_light[1], EW_light[0]);
    end
    
endmodule