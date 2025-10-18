// Traffic Light Controller using Finite State Machine
// Controls a simple traffic light system with RED, YELLOW, GREEN lights
// States: North-South Green, North-South Yellow, East-West Green, East-West Yellow

module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South light: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] ew_light   // East-West light: [2]=Red, [1]=Yellow, [0]=Green
);

    // Define states
    parameter NS_GREEN  = 4'b0001;
    parameter NS_YELLOW = 4'b0010;
    parameter EW_GREEN  = 4'b0100;
    parameter EW_YELLOW = 4'b1000;
    
    // Internal state register
    reg [3:0] current_state, next_state;
    
    // Timer for controlling state duration
    reg [23:0] timer;  // 24-bit timer for longer durations
    parameter NS_GREEN_TIME = 24'd5000000;   // Time for NS Green (adjust as needed)
    parameter NS_YELLOW_TIME = 24'd1000000;  // Time for NS Yellow
    parameter EW_GREEN_TIME = 24'd5000000;   // Time for EW Green
    parameter EW_YELLOW_TIME = 24'd1000000;  // Time for EW Yellow
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            timer <= 24'd0;
        end
        else begin
            if (current_state != next_state) begin
                current_state <= next_state;
                timer <= 24'd0;  // Reset timer when changing state
            end
            else begin
                timer <= timer + 24'd1;  // Increment timer
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            NS_GREEN: 
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
                    
            NS_YELLOW:
                if (timer >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
                    
            EW_GREEN:
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
                    
            EW_YELLOW:
                if (timer >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
                    
            default: next_state = NS_GREEN;
        endcase
    end
    
    // Output logic - set light values based on current state
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // Green
                ew_light = 3'b100;  // Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // Yellow
                ew_light = 3'b100;  // Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b001;  // Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b010;  // Yellow
            end
            default: begin
                ns_light = 3'b100;  // Red (safe state)
                ew_light = 3'b100;  // Red (safe state)
            end
        endcase
    end
    
endmodule