// Design Module

module mux_8to1 #(
  parameter Width= 1
)(
  input [2:0] sel,
  input [Width-1:0] in0, in1, in2, in3,
  input [Width-1:0] in4, in5, in6, in7,
  output reg [Width-1:0] out
);
  always @(*) begin
    case(sel)
      3'b000: begin
        out= in0;
      end
      3'b001: begin
        out= in1;
      end
      3'b010: begin
        out= in2;
      end
      3'b011: begin
        out= in3;
      end
      3'b100: begin
        out= in4;
      end
      3'b101: begin
        out= in5;
      end
      3'b110: begin
        out= in6;
      end
      3'b111: begin
        out= in7;
      end
      default: begin
        out= {Width{1'b0}};
      end
    endcase
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_mux_8to1;
  localparam Width= 1;
  reg [2:0] sel;
  reg [Width-1:0] in0, in1, in2, in3;
  reg [Width-1:0] in4, in5, in6, in7;
  wire [Width-1:0] out;
  integer i;
  mux_8to1 #(
    .Width(Width)
  ) dut(
    .sel(sel),
    .in0(in0), .in1(in1), .in2(in2), .in3(in3),
    .in4(in4), .in5(in5), .in6(in6), .in7(in7),
    .out(out)
  );
  initial begin
    for(i= 0; i< 2** (8* Width+ 3); i= i+ 1) begin
      {sel, in0, in1, in2, in3, in4, in5, in6, in7}= i[8*Width+2:0]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_mux_8to1);
    $display("Bit Width= %0d", Width);
    $display("|TIME|SEL|IN0|IN1|IN2|IN3|IN4|IN5|IN6|IN7|OUT|");
    $display("|-|-|-|-|-|-|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|%b|%b|%b|%b|%b|%b|", $time, sel, in0, in1, in2, in3, in4, in5, in6, in7, out);
  end
endmodule
