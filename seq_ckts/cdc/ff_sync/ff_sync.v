// Design Module

module ff_sync #(
  parameter Width= 1,
  parameter FF_Count= 2
)(
  input clk, rst,
  input [Width-1:0] in,
  output [Width-1:0] out
);
  integer i;
  reg [Width-1:0] sync [FF_Count-1:0];
  assign out= sync[FF_Count-1];
  always @(posedge clk or posedge rst) begin
    if(rst) begin
      for(i= 0; i< FF_Count; i= i+ 1) begin    
        sync[i]<= 'b0;
      end
    end
    else begin
      for(i= 0; i< FF_Count; i= i+ 1) begin
        if(i== 0)
          sync[i]<= in;
        else
          sync[i]<= sync[i-1];
      end
    end
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_ff_sync;
  localparam Width= 2;
  localparam FF_Count= 2;
  reg clk, rst;
  reg [Width-1:0] in;
  wire [Width-1:0] out;
  integer i;
  ff_sync #(
    .Width(Width),
    .FF_Count(FF_Count)
  ) dut(
    .clk(clk), .rst(rst),
    .in(in),
    .out(out)
  );
  always #5 clk= ~clk;
  initial begin
    clk= 1'b0; rst= 1'b1; #10;
    rst= 1'b0; #10;
    repeat (10) begin
      in= $random; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_ff_sync);
    $display("Bit Width= %0d, Flop Count= %0d", Width, FF_Count);
    $display("|CLK|RST|IN|OUT|");
    $display("|-|-|-|-|");
    $monitor("|%b|%b|%b|%b|", clk, rst, in, out);
  end
endmodule
