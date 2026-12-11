// Design Module

module demux_1to2 #(
  parameter Width= 1
)(
  input sel,
  input [Width-1:0] in,
  output [Width-1:0] out0, out1
);
  assign out0= (sel!= 1'b0)? {Width{1'b0}}: in;
  assign out1= (sel!= 1'b0)? in: {Width{1'b0}};
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_demux_1to2;
  localparam Width= 2;
  reg sel;
  reg [Width-1:0] in;
  wire [Width-1:0] out0, out1;
  integer i;
  demux_1to2 #(
    .Width(Width)
  ) dut(
    .sel(sel),
    .in(in),
    .out0(out0), .out1(out1)
  );
  initial begin
    for(i= 0; i< 2** (Width+ 1); i= i+ 1) begin
      {sel, in}= i[Width:0]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_demux_1to2);
    $display("Bit Width= %0d", Width);
    $display("|TIME|SEL|IN|OUT0|OUT1|");
    $display("|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|", $time, sel, in, out0, out1);
  end
endmodule
