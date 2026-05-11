module traffic_light_fsm (
    input wire clk,
    input wire rst_n,
    // Outputs: North-South and East-West lights
    // 2'b00: Red, 2'b01: Yellow, 2'b10: Green
    output reg [1:0] ns_light,
    output reg [1:0] ew_light
);

    // State Encoding
    localparam ST_NS_GREEN  = 2'b00;
    localparam ST_NS_YELLOW = 2'b01;
    localparam ST_EW_GREEN  = 2'b10;
    localparam ST_EW_YELLOW = 2'b11;

    reg [1:0] current_state, next_state;
    
    // Timer parameters (adjust based on clock frequency)
    // Assuming 50MHz clock: 
    // Green: 10s, Yellow: 3s
    localparam CNT_MAX_GREEN  = 50_000_000 - 1; 
    localparam CNT_MAX_YELLOW = 30_000_000 - 1;

    reg [25:0] timer_cnt;
    reg timer_done;

    // Timer Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            timer_cnt <= 0;
            timer_done <= 0;
        end else begin
            if (timer_done)
                timer_done <= 0;
            else if (timer_cnt == ((current_state == ST_NS_GREEN || current_state == ST_EW_GREEN) ? CNT_MAX_GREEN : CNT_MAX_YELLOW)) begin
                timer_cnt <= 0;
                timer_done <= 1;
            end else begin
                timer_cnt <= timer_cnt + 1;
            end
        end
    end

    // Next State Logic
    always @(*) begin
        case (current_state)
            ST_NS_GREEN:  next_state = timer_done ? ST_NS_YELLOW : ST_NS_GREEN;
            ST_NS_YELLOW: next_state = timer_done ? ST_EW_GREEN  : ST_NS_YELLOW;
            ST_EW_GREEN:  next_state = timer_done ? ST_EW_YELLOW : ST_EW_GREEN;
            ST_EW_YELLOW: next_state = timer_done ? ST_NS_GREEN  : ST_EW_YELLOW;
            default:      next_state = ST_NS_GREEN;
        endcase
    end

    // Sequential State Update
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= ST_NS_GREEN;
        else if (timer_done)
            current_state <= next_state;
    end

    // Output Logic (Moore Machine)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            ns_light <= 2'b10; // Green
            ew_light <= 2'b00; // Red
        end else begin
            case (current_state)
                ST_NS_GREEN: begin
                    ns_light <= 2'b10; // Green
                    ew_light <= 2'b00; // Red
                end
                ST_NS_YELLOW: begin
                    ns_light <= 2'b01; // Yellow
                    ew_light <= 2'b00; // Red
                end
                ST_EW_GREEN: begin
                    ns_light <= 2'b00; // Red
                    ew_light <= 2'b10; // Green
                end
                ST_EW_YELLOW: begin
                    ns_light <= 2'b00; // Red
                    ew_light <= 2'b01; // Yellow
                end
                default: begin
                    ns_light <= 2'b10;
                    ew_light <= 2'b00;
                end
            endcase
        end
    end

endmodule
