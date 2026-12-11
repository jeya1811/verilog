// Design Module

module encoder#(
  parameter Width= 2
)(
  input [Width-1:0] in,
  output reg [$clog2(Width)-1:0] out,
  output valid
);
  integer idx;
  assign valid= (in!= {Width{1'b0}})&& ((in& (in- {{Width- 1{1'b0}}, 1'b1}))== {Width{1'b0}});
  always @(*) begin
    out= {$clog2(Width){1'b0}};
    for(idx= 0; idx< Width; idx= idx+ 1) begin
      if(in[idx]!= 1'b0) begin
        out= out| idx[$clog2(Width)-1:0];
      end
    end
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_encoder;
  localparam Width= 4;
  reg [Width-1:0] in;
  wire [$clog2(Width)-1:0] out;
  wire valid;
  integer i;
  encoder #(
    .Width(Width)
  ) dut(
    .in(in),
    .out(out),
    .valid(valid)
  );
  initial begin
    for(i= 0; i< 2** Width; i= i+ 1) begin
      in= i[Width-1:0]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_encoder);
    $display("Bit Width= %0d", Width);
    $display("|TIME|IN|OUT|VALID|");
    $display("|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|", $time, in, out, valid);
  end
endmodule
