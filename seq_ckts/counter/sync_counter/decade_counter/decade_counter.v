// Design Module

module decade_counter(
  input clk, rst,
  output [3:0] out
);
  wire mod_rst= (out== 4'b1010)|| rst;
  genvar i;
  generate
    for(i= 0; i< 4; i= i+ 1) begin: decade
      if(i== 0) begin
        t_ff u(
          .clk(clk), .rst(mod_rst),
          .t(1'b1),
          .q(out[i])
        );
      end
      else begin
        t_ff u(
          .clk(clk), .rst(mod_rst),
          .t(&(out[i-1:0])),
          .q(out[i])
        );
      end
    end
  endgenerate
endmodule

module t_ff(
  input clk, rst,
  input t,
  output reg q
);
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
module tb_decade_counter;
  reg clk, rst;
  wire [3:0] out;
  integer i;
  decade_counter dut(
    .clk(clk), .rst(rst),
    .out(out)
  );
  always #5 clk= ~clk;
  initial begin
    clk= 1'b0; rst= 1'b1;
    #10; rst= 1'b0;
    for(i= 0; i< 10; i= i+ 1) begin
      #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_decade_counter);
    $display("|TIME|CLK|RST|OUT|");
    $display("|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|", $time, clk, rst, out);
  end
endmodule
