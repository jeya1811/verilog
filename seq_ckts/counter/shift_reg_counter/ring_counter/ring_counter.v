// Design Module

module ring_counter #(
  parameter Width= 2
)(
  input clk, rst,
  output [Width-1:0] out
);
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: ring
      if(Width== 1) begin
        d_ff u(
          .clk(clk), .rst(1'b0),
          .prst(rst),
          .d(out[0]),
          .q(out[0])
        );
      end
      else begin
        if(i== Width-1) begin
          d_ff u(
            .clk(clk), .rst(1'b0),
            .prst(rst),
            .d(out[0]),
            .q(out[i])
          );
        end
        else begin
          d_ff u(
            .clk(clk), .rst(rst),
            .prst(1'b0),
            .d(out[i+1]),
            .q(out[i])
          );
        end
      end
    end
  endgenerate
endmodule

module d_ff(
  input clk, rst,
  input prst,
  input d,
  output reg q
);
  always @(posedge clk or posedge rst or posedge prst) begin
    if(rst!= 1'b0) begin
      q<= 1'b0;
    end
    else if(prst!= 1'b0) begin
      q<= 1'b1;
    end
    else begin
      q<= d;
    end
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_ring_counter;
  localparam Width= 4;
  reg clk, rst;
  wire [Width-1:0] out;
  integer i;
  ring_counter #(
    .Width(Width)
  ) dut(
    .clk(clk), .rst(rst),
    .out(out)
  );
  always #5 clk= ~clk;
  initial begin
    clk= 1'b0; rst= 1'b1;
    #10; rst= 1'b0;
    for(i= 0; i< Width; i= i+ 1) begin
      #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_ring_counter);
    $display("Counter Mod= %0d", Width);
    $display("|TIME|CLK|RST|OUT|");
    $display("|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|", $time, clk, rst, out);
  end
endmodule
