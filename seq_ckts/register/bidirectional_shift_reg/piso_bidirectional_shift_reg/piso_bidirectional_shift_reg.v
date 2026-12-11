// Design Module

module piso_bidirectional_shift_reg #(
  parameter Width= 2
)(
  input clk, rst,
  input load, dir,
  input [Width-1:0] in,
  output out
);
  wire [Width-1:0] tout;
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: piso_bidirectional
      if(Width== 1) begin
        d_ff u(
          .clk(clk), .rst(rst),
          .d((load!= 1'b0)? in[i]: 1'b0),
          .q(tout[i])
        );
      end
      else begin
        if(i== 0) begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((load!= 1'b0)? in[i]: (dir!= 1'b0)? tout[i+1]: 1'b0),
            .q(tout[i])
          );
        end
        else if(i== Width-1) begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((load!= 1'b0)? in[i]: (dir!= 1'b0)? 1'b0: tout[i-1]),
            .q(tout[i])
          );
        end
        else begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((load!= 1'b0)? in[i]: (dir!= 1'b0)? tout[i+1]: tout[i-1]),
            .q(tout[i])
          );
        end
      end
    end
  endgenerate
  assign out= (dir!= 1'b0)? tout[0]: tout[Width-1];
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
module tb_piso_bidirectional_shift_reg;
  localparam Width= 4;
  reg clk, rst;
  reg load, dir;
  reg [Width-1:0] in;
  wire out;
  integer i, j;
  piso_bidirectional_shift_reg #(
    .Width(Width)
  ) dut(
    .clk(clk), .rst(rst),
    .load(load), .dir(dir),
    .in(in),
    .out(out)
  );
  always #5 clk= ~clk;
  initial begin
    clk= 1'b0; rst= 1'b1;
    #10; rst= 1'b0;
    for(i= 0; i< 2** Width; i= i+ 1) begin
      load= 1'b1; dir= 1'b1; in= i[Width-1:0]; #10;
      load= 1'b0;
      for(j= 0; j< Width-1; j= j+ 1) begin
        #10;
      end
      load= 1'b1; dir= 1'b0; in= i[Width-1:0]; #10;
      load= 1'b0;
      for(j= 0; j< Width-1; j= j+ 1) begin
        #10;
      end
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_piso_bidirectional_shift_reg);
    $display("FlipFlop Count= %0d", Width);
    $display("|TIME|CLK|RST|LOAD|DIR|IN|OUT|");
    $display("|-|-|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|%b|%b|", $time, clk, rst, load, dir, in, out);
  end
endmodule
