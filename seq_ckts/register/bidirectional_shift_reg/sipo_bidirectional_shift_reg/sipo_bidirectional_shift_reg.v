// Design Module

module sipo_bidirectional_shift_reg #(
  parameter Width= 2
)(
  input clk, rst,
  input dir,
  input in,
  output [Width-1:0] out
);
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: sipo_bidirectional
      if(Width== 1) begin
        d_ff u(
          .clk(clk), .rst(rst),
          .d(in),
          .q(out[i])
        );
      end
      else begin
        if(i== 0) begin
          d_ff u(
            .clk(clk) , .rst(rst),
            .d((dir!= 1'b0)? out[i+1]: in),
            .q(out[i])
          );
        end
        else if(i== Width-1) begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((dir!= 1'b0)? in: out[i-1]),
            .q(out[i])
          );
        end
        else begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((dir!= 1'b0)? out[i+1]: out[i-1]),
            .q(out[i])
          );
        end
      end
    end
  endgenerate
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
module tb_sipo_bidirectional_shift_reg;
  localparam Width= 4;
  reg clk, rst;
  reg [7:0] in_seq;
  reg dir, in;
  wire [Width-1:0] out;
  integer i;
  sipo_bidirectional_shift_reg #(
    .Width(Width)
  ) dut(
    .clk(clk), .rst(rst),
    .dir(dir),
    .in(in),
    .out(out)
  );
  always #5 clk= ~clk;
  initial begin
    in_seq= 8'b10111001;
    clk= 1'b0; rst= 1'b1;
    #10; rst= 1'b0;
    for(i= 0; i< 2** 3; i= i+ 1) begin
      dir= 1'b1; in= in_seq[7-i]; #10;
    end
    for(i= 0; i< 2** 3; i= i+ 1) begin
      dir= 1'b0; in= in_seq[7-i]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_sipo_bidirectional_shift_reg);
    $display("FlipFlop Count= %0d", Width);
    $display("|TIME|CLK|RST|DIR|IN|OUT|");
    $display("|-|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|%b|", $time, clk, rst, dir, in, out);
  end
endmodule
