// Design Module

module sr_ff(
  input clk, rst,
  input s, r,
  output reg q,
  output q_n
);
  assign q_n= ~q;
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= 1'b0;
    end
    else begin
      case({s, r})
        2'b00: begin
          q<= q;
        end
        2'b01: begin
          q<= 1'b0;
        end
        2'b10: begin
          q<= 1'b1;
        end
        2'b11: begin
          q<= 1'bx;
        end
        default: begin
          q<= 1'bx;
        end
      endcase
    end
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_sr_ff;
  reg clk, rst;
  reg s, r;
  wire q, q_n;
  integer i;
  sr_ff dut(
    .clk(clk), .rst(rst),
    .s(s), .r(r),
    .q(q),
    .q_n(q_n)
  );
  always #5 clk= ~clk;
  initial begin
    clk= 1'b0; rst= 1'b1;
    #10; rst= 1'b0;
    for(i= 0; i< 2** 2; i= i+ 1) begin
      {s, r}= i[1:0]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_sr_ff);
    $display("|TIME|CLK|RST|S|R|Q|Qn|");
    $display("|-|-|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|%b|%b|", $time, clk, rst, s, r, q, q_n);
  end
endmodule
