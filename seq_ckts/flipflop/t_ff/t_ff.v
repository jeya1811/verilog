// Design Module

module t_ff(
  input clk, rst,
  input t,
  output reg q,
  output q_n
);
  assign q_n= ~q;
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= 1'b0;
    end
    else begin
      case(t)
        1'b0: begin
          q<= q;
        end
        1'b1: begin
          q<= ~q;
        end
      endcase
    end
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_t_ff;
  reg clk, rst;
  reg t;
  wire q, q_n;
  integer i;
  t_ff dut(
    .clk(clk), .rst(rst),
    .t(t),
    .q(q),
    .q_n(q_n)
  );
  always #5 clk= ~clk;
  initial begin
    clk= 1'b0; rst= 1'b1;
    #10; rst= 1'b0;
    for(i= 0; i< 2** 1; i= i+ 1) begin
      t= i[0]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_t_ff);
    $display("|TIME|CLK|RST|T|Q|Qn|");
    $display("|-|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|%b|", $time, clk, rst, t, q, q_n);
  end
endmodule
