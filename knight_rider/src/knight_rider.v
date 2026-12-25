module knight_rider (
    input  wire clk,
    output wire [5:0] led
);

    localparam MAX_COUNT = 2_700_000;  // 0.1 seconds per step
    
    reg [24:0] counter = 0;
    reg tick = 0;
    reg [2:0] position = 0;
    reg direction = 0;
    
    always @(posedge clk) begin
        if (counter == MAX_COUNT - 1) begin
            counter <= 0;
            tick <= 1;
        end else begin
            counter <= counter + 1;
            tick <= 0;
        end
    end
    
    always @(posedge clk) begin
        if (tick) begin
            if (direction == 0) begin
                if (position == 5) begin
                    position <= 4;
                    direction <= 1;
                end else begin
                    position <= position + 1;
                end
            end else begin
                if (position == 0) begin
                    position <= 1;
                    direction <= 0;
                end else begin
                    position <= position - 1;
                end
            end
        end
    end
    
    reg [5:0] pattern;
    always @(*) begin
        pattern = 6'b000000;
        pattern[position] = 1;
    end
    
    // Active-low fix: invert the pattern
    assign led = ~pattern;
    
endmodule