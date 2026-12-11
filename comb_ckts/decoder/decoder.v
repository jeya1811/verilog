// Design Module

module decoder #(
  parameter Width= 2
)(
  input en,
  input [Width-1:0] in,
  output [(2**Width)-1:0] out
);
  assign out= en? {{(2** Width)- 1{1'b0}}, 1'b1}<< in: {{(2** Width){1'b0}}};
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_decoder;
  localparam Width= 4;
  reg en;
  reg [Width-1:0] in;
  wire [(2**Width)-1:0] out;
  integer i;
  decoder #(
    .Width(Width)
  ) dut(
    .en(en),
    .in(in),
    .out(out)
  );
  initial begin
    for(i= 0; i< 2** (Width+ 1); i= i+ 1) begin
      {en, in}= i[Width:0]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_decoder);
    $display("Bit Width= %0d", Width);
    $display("|TIME|EN|IN|OUT|");
    $display("|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|", $time, en, in, out);
  end
endmodule
