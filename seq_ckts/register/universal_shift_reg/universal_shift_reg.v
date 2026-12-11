// Design Module

module universal_shift_reg #(
  parameter Width= 2
)(
  input clk, rst,
  input load, dir,
  input serial_in,
  input [Width-1:0] parallel_in,
  output serial_out,
  output [Width-1:0] parallel_out
);
  wire [Width-1:0] tout;
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: universal
      if(Width== 1) begin
        d_ff u(
          .clk(clk), .rst(rst),
          .d((load!= 1'b0)? parallel_in[i]: serial_in),
          .q(tout[i])
        );
      end
      else begin
        if(i== 0) begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((load!= 1'b0)? parallel_in[i]: (dir!= 1'b0)? tout[i+1]: serial_in),
            .q(tout[i])
          );
        end
        else if(i== Width-1) begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((load!= 1'b0)? parallel_in[i]: (dir!= 1'b0)? serial_in: tout[i-1]),
            .q(tout[i])
          );
        end
        else begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((load!= 1'b0)? parallel_in[i]: (dir!= 1'b0)? tout[i+1]: tout[i-1]),
            .q(tout[i])
          );
        end
      end
    end
  endgenerate
  assign serial_out= (dir!= 1'b0)? tout[0]: tout[Width-1];
  assign parallel_out= tout;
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
module tb_universal_shift_reg;
  localparam Width= 4;
  reg clk, rst;
  reg [7:0] in_seq;
  reg load, dir;
  reg serial_in;
  reg [Width-1:0] parallel_in;
  wire serial_out;
  wire [Width-1:0] parallel_out;
  integer i, j;
  universal_shift_reg #(
    .Width(Width)
  ) dut(
    .clk(clk), .rst(rst),
    .load(load), .dir(dir),
    .serial_in(serial_in),
    .parallel_in(parallel_in),
    .serial_out(serial_out),
    .parallel_out(parallel_out)
  );
  always #5 clk= ~clk;
  initial begin
    in_seq= 8'b01011001;
    clk= 1'b0; rst= 1'b1;
    #10; rst= 1'b0;
    for(i= 0; i< 2** Width; i= i+ 1) begin
      load= 1'b1; dir= 1'b1; parallel_in= i[Width-1:0]; serial_in= in_seq[i% 8]; #10;
      load= 1'b0;
      for(j= 0; j< Width-1; j= j+ 1) begin
        #10;
      end
      load= 1'b1; dir= 1'b0; parallel_in= i[Width-1:0]; serial_in= in_seq[i% 8]; #10;
      load= 1'b0;
      for(j= 0; j< Width-1; j= j+ 1) begin
        #10;
      end
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_universal_shift_reg);
    $display("FlipFlop Count= %0d", Width);
    $display("|TIME|CLK|RST|LOAD|DIR|SERIAL_IN|PARALLEL_IN|SERIAL_OUT|PARALLEL_OUT|");
    $display("|-|-|-|-|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|%b|%b|%b|%b|", $time, clk, rst, load, dir, serial_in, parallel_in, serial_out, parallel_out);
  end
endmodule
