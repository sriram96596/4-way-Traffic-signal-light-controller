// module name and inputs & outputs declaration
module traffic_light_controller(
input clk, rst,
output reg [2:0] North, West, East, South);

// state variable declaration
parameter [2:0] N=3'b000, NY=3'b001, W=3'b010, WY=3'b011, E=3'b100, EY=3'b101, S=3'b110, SY=3'b111;

//intermediate daclaration
reg [3:0] count;
reg [2:0] next_state;
reg [2:0] current_state;

//state register logic

always @(posedge clk, negedge rst)
begin
if(~rst)
begin
current_state <= N ;
count <= 4'b0000;
end
else
begin
current_state <= next_state;
if(next_state != current_state)
count <= 4'b0000;
else
count <= count + 4'b0001;
end
end

// next state logic

always@(*)
begin
next_state = current_state;
case(current_state)
N: if(count==4'b1111) next_state = NY;
NY: if(count==4'b0011) next_state = W;
W: if(count==4'b1111) next_state = WY;
WY: if(count==4'b0011) next_state = E;
E: if(count==4'b1111) next_state = EY;
EY: if(count==4'b0011) next_state = S;
S: if(count==4'b1111) next_state = SY;
SY: if(count==4'b0011) next_state = N;
default: next_state = N;
endcase
end


//output combinaitonal logic
always @(*)
begin
       North = 3'b100;
       West  = 3'b100;
       East  = 3'b100;
       South = 3'b100;
   case (current_state)
      N:  North = 3'b001;
      NY: North = 3'b010;
      W:  West  = 3'b001;
      WY: West  = 3'b010;
      E:  East  = 3'b001;
      EY: East  = 3'b010;
      S:  South = 3'b001;
      SY: South = 3'b010;

    endcase
end

endmodule


// testbench code
`timescale 1ns/1ns
module traffic_light_controller_tb;
  reg clk = 0, rst = 1;
  wire [2:0] North, West, East, South;

  traffice_light_controller dut(
    .clk(clk), .rst(rst),
    .North(North), .West(West), .East(East), .South(South));

  always #5 clk = ~clk;      // 10 ns clock

  initial begin
    #2  rst = 0;            // apply reset
    #10 rst = 1;             // release it
    #1000 $finish;           // long enough for a full round
  end
endmodule


