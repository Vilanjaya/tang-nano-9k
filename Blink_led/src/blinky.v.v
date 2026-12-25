module blinky (
    input  wire clk,    // 27 MHz system clock
    output wire led     // Output to the LED
);

    // 27,000,000 cycles per second / 2 = 13,500,000
    // We count to 13,500,000 to create a 1 second period (0.5s on, 0.5s off)
    localparam MAX_COUNT = 13_500_000;
    
    reg [23:0] counter = 0;   // A 24-bit register to keep track of time
    reg led_reg = 0;          // An internal register for the LED state
    
    // This 'always' block runs every time the clock has a rising edge
    always @(posedge clk) begin
        if (counter == MAX_COUNT - 1) begin
            counter <= 0;        // Reset the counter
            led_reg <= ~led_reg; // Toggle the LED state
        end else begin
            counter <= counter + 1; // Keep counting
        end
    end
    
    // Drive the output pin with our internal register
    assign led = led_reg;
    
endmodule