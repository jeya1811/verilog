// Design Module

module d_ff(
  input clk, rst,
  input d,
  output reg q,
  output q_n
);
  assign q_n= ~q;
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= 1'b0;
    end
    else begin
      case(d)
        1'b0: begin
          q<= 1'b0;
        end
        1'b1: begin
          q<= 1'b1;
        end
      endcase
    end
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_d_ff;
  reg clk, rst;
  reg d;
  wire q, q_n;
  integer i;
  d_ff dut(
    .clk(clk), .rst(rst),
    .d(d),
    .q(q),
    .q_n(q_n)
  );
  always #5 clk= ~clk;
  initial begin
    clk= 1'b0; rst= 1'b1;
    #10; rst= 1'b0;
    for(i= 0; i< 2** 1; i= i+ 1) begin
      d= i[0]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_d_ff);
    $display("|TIME|CLK|RST|D|Q|Qn|");
    $display("|-|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|%b|", $time, clk, rst, d, q, q_n);
  end
endmodule
