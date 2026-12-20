// Design Module

module leading_zero_detector #(
  parameter Width= 1
)(
  input [Width-1:0] in,
  output reg [$clog2(Width):0] out
);
  integer i;
  always @(*) begin
    out= {$clog2(Width)+ 1{1'b0}};
    for(i= Width-1; i>= 0; i= i- 1) begin
      if((in[i]== 1'b0)&& (out== Width- i- 1)) begin
        out= out+ 1;
      end
    end
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_leading_zero_detector;
  localparam Width= 4;
  reg [Width-1:0] in;
  wire [$clog2(Width):0] out;
  integer i;
  leading_zero_detector #(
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
    $dumpvars(0, tb_leading_zero_detector);
    $display("Bit Width= %0d", Width);
    $display("|TIME|IN|OUT|");
    $display("|-|-|-|");
    $monitor("|%0t|%b|%b|", $time, in, out);
  end
endmodule
