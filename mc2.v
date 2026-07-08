module mc2(
    input clk,               // 50 MHz clock
    input rst,
    input [5:0] letter_sel,  // 0–35 (A–Z + 0–9)
    output reg led,
    output reg [6:0] seg
);

// CLOCK DIVIDER
reg [25:0] clk_div;
reg tick;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        clk_div <= 0;
        tick <= 0;
    end
    else
    begin
        if(clk_div == 25_000_000)
        begin
            clk_div <= 0;
            tick <= 1;
        end
        else
        begin
            clk_div <= clk_div + 1;
            tick <= 0;
        end
    end
end


// MORSE STORAGE
reg [7:0] morse;
reg [3:0] length;

always @(*)
begin
case(letter_sel)

// LETTERS A–Z
0:  begin morse=8'b01;   length=2; seg=7'b0001000; end // A
1:  begin morse=8'b1000; length=4; seg=7'b0000011; end // B
2:  begin morse=8'b1010; length=4; seg=7'b1000110; end // C
3:  begin morse=8'b100;  length=3; seg=7'b0100001; end // D
4:  begin morse=8'b0;    length=1; seg=7'b0000110; end // E
5:  begin morse=8'b0010; length=4; seg=7'b0001110; end // F
6:  begin morse=8'b110;  length=3; seg=7'b0010000; end // G
7:  begin morse=8'b0000; length=4; seg=7'b0001001; end // H
8:  begin morse=8'b00;   length=2; seg=7'b1111001; end // I
9:  begin morse=8'b0111; length=4; seg=7'b1100001; end // J
10: begin morse=8'b101;  length=3; seg=7'b0001010; end // K
11: begin morse=8'b0100; length=4; seg=7'b1000111; end // L
12: begin morse=8'b11;   length=2; seg=7'b0101011; end // M
13: begin morse=8'b10;   length=2; seg=7'b0101011; end // N
14: begin morse=8'b111;  length=3; seg=7'b1000000; end // O
15: begin morse=8'b0110; length=4; seg=7'b0001100; end // P
16: begin morse=8'b1101; length=4; seg=7'b0011000; end // Q
17: begin morse=8'b010;  length=3; seg=7'b0101111; end // R
18: begin morse=8'b000;  length=3; seg=7'b0010010; end // S
19: begin morse=8'b1;    length=1; seg=7'b0000111; end // T
20: begin morse=8'b001;  length=3; seg=7'b1000001; end // U
21: begin morse=8'b0001; length=4; seg=7'b1100011; end // V
22: begin morse=8'b011;  length=3; seg=7'b0101010; end // W
23: begin morse=8'b1001; length=4; seg=7'b0001001; end // X
24: begin morse=8'b1011; length=4; seg=7'b0010001; end // Y
25: begin morse=8'b1100; length=4; seg=7'b0100100; end // Z


// DIGITS 0–9
26: begin morse=8'b11111; length=5; seg=7'b1000000; end // 0
27: begin morse=8'b01111; length=5; seg=7'b1111001; end // 1
28: begin morse=8'b00111; length=5; seg=7'b0100100; end // 2
29: begin morse=8'b00011; length=5; seg=7'b0110000; end // 3
30: begin morse=8'b00001; length=5; seg=7'b0011001; end // 4
31: begin morse=8'b00000; length=5; seg=7'b0010010; end // 5
32: begin morse=8'b10000; length=5; seg=7'b0000010; end // 6
33: begin morse=8'b11000; length=5; seg=7'b1111000; end // 7
34: begin morse=8'b11100; length=5; seg=7'b0000000; end // 8
35: begin morse=8'b11110; length=5; seg=7'b0010000; end // 9

default: begin morse=0; length=0; seg=7'b1111111; end

endcase
end


// FSM STATES
parameter IDLE = 0;
parameter SYMBOL = 1;
parameter GAP = 2;

reg [1:0] state;
reg [3:0] index;
reg [2:0] timer;


// FSM LOGIC
always @(posedge tick or posedge rst)
begin

if(rst)
begin
    state <= IDLE;
    index <= 0;
    timer <= 0;
    led <= 0;
end

else
begin

case(state)

IDLE:
begin
    index <= 0;
    state <= SYMBOL;
end


SYMBOL:
begin

    if(timer == 0)
    begin

        if(index < length)
        begin

            if(morse[length-1-index] == 0)
                timer <= 1;   // DOT
            else
                timer <= 3;   // DASH

            led <= 1;
            index <= index + 1;

        end

        else
        begin
            led <= 0;
            timer <= 2;
            state <= GAP;
        end

    end
    else
    begin
        timer <= timer - 1;

        if(timer == 1)
            led <= 0;
    end

end


GAP:
begin

    if(timer == 0)
        state <= IDLE;
    else
        timer <= timer - 1;

end

endcase

end

end

endmodule
