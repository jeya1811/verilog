// Design Module

module piso_right_shift_reg #(
  parameter Width= 2
)(
  input clk, rst,
  input load,
  input [Width-1:0] in,
  output out
);
  wire [Width-1:0] tout;
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: piso_right
      if(i== Width-1) begin
        d_ff u(
          .clk(clk), .rst(rst),
          .d((load!= 1'b0)? in[i]: 1'b0),
          .q(tout[i])
        );
      end
      else begin
        d_ff u(
          .clk(clk), .rst(rst),
          .d((load!= 1'b0)? in[i]: tout[i+1]),
          .q(tout[i])
        );
      end
    end
  endgenerate
  assign out= tout[0];
endmodule

module d_ff(
  input clk, rst,
  input d,
  output reg q
);
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= 1'b0;
    end
    else begin
      q<= d;
    end
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_piso_right_shift_reg;
  localparam Width= 4;
  reg clk, rst;
  reg load;
  reg [Width-1:0] in;
  wire out;
  integer i, j;
  piso_right_shift_reg #(
    .Width(Width)
  ) dut(
    .clk(clk), .rst(rst),
    .load(load),
    .in(in),
    .out(out)
  );
  always #5  clk= ~clk;
  initial begin
    clk= 1'b0; rst= 1'b1;
    #10; rst= 1'b0;
    for(i= 0; i< 2** Width; i= i+ 1) begin
      load= 1'b1; in= i[Width-1:0]; #10;
      load= 1'b0;
      for(j= 0; j< Width-1; j= j+ 1) begin
        #10;
      end
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_piso_right_shift_reg);
    $display("FlipFlop Count= %0d", Width);
    $display("|TIME|CLK|RST|LOAD|IN|OUT|");
    $display("|-|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|%b|", $time, clk, rst, load, in, out);
  end
endmodule
