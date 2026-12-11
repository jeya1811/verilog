// Design Module

module decrementer #(
  parameter Width= 1
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= in- 1'b1;
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_decrementer;
  localparam Width= 4;
  reg [Width-1:0] in;
  wire [Width-1:0] out;
  integer i;
  decrementer #(
    .Width(Width)
  ) dut(
    .in(in),
    .out(out)
  );
  initial begin
    for(i= 0; i< 2** Width; i= i+ 1) begin
      in= i[Width-1:0]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_decrementer);
    $display("Bit Width= %0d", Width);
    $display("|TIME|IN|OUT|");
    $display("|-|-|-|");
    $monitor("|%0t|%b|%b|", $time, in, out);
  end
endmodule
