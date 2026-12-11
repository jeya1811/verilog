// Design Module

module binary_excess3 #(
  parameter Width= 2
)(
  input [Width-1:0] in,
  output [(((Width*1233+4095)/4096)*4)-1:0] out_excess3,
  output [Width-1:0] out_binary
);
  binary_to_excess3 #(
    .Width(Width)
  ) u0(
    .in(in),
    .out(out_excess3)
  );
  excess3_to_binary #(
    .Width(Width)
  ) u1(
    .in(out_excess3),
    .out(out_binary)
  );
endmodule

module binary_to_excess3 #(
  parameter Width= 2
)(
  input [Width-1:0] in,
  output reg [(((Width*1233+4095)/4096)*4)-1:0] out
);
  localparam digits= (Width* 1233+ 4095)/ 4096;
  localparam bcd= digits* 4;
  reg [(bcd+Width)-1:0] temp;
  integer i, j;
  always @(*) begin
    temp= {{bcd{1'b0}}, in};
    for(i= 0; i< Width; i= i+ 1) begin
      for(j= 0; j< digits; j= j+ 1) begin
        if(temp[Width+j*4+:4]>=4'b0101) begin
          temp[Width+j*4+:4] = temp[Width+j*4+:4] + 4'b0011;
        end
      end
      temp= temp<< 1;
    end
    for(i= 0; i< digits; i= i+ 1) begin
      temp[Width+i*4+:4] = temp[Width+i*4+:4] + 4'b0011;
    end
    out= temp[(bcd+Width)-1:Width];
  end
endmodule

module excess3_to_binary #(
  parameter Width= 2
)(
  input [(((Width*1233+4095)/4096)*4)-1:0] in,
  output reg [Width-1:0] out
);
  localparam digits= (Width* 1233+ 4095)/ 4096;
  localparam bcd= digits* 4;
  reg [(bcd+Width)-1:0] temp;
  integer i, j;
  always @(*) begin
    temp= {in, {Width{1'b0}}};
    for(i= 0; i< digits; i= i+ 1) begin
      temp[Width+i*4+:4]= temp[Width+i*4+:4]- 4'b0011;
    end
    for(i= 0; i< Width; i= i+ 1) begin
      temp= temp>> 1;
      for(j= 0; j< digits; j= j+ 1) begin
        if(temp[Width+j*4+:4]>=4'b1000) begin
          temp[Width+j*4+:4]= temp[Width+j*4+:4]- 4'b0011;
        end
      end
    end
    out= temp[Width-1:0];
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_binary_excess3;
  localparam Width= 4;
  reg [Width-1:0] in;
  wire [(((Width*1233+4095)/4096)*4)-1:0] out_excess3;
  wire [Width-1:0] out_binary;
  integer i;
  binary_excess3 #(
    .Width(Width)
  ) dut(
    .in(in),
    .out_excess3(out_excess3),
    .out_binary(out_binary)
  );
  initial begin
    for(i= 0; i< 2** Width; i= i+ 1) begin
      in= i[Width-1:0]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_binary_excess3);
    $display("Bit Width= %0d, Excess3 Width= %0d", Width, (((Width*1233+4095)/4096)*4));
    $display("|TIME|IN|OUT_EXCESS3|OUT_BINARY|");
    $display("|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|", $time, in, out_excess3, out_binary);
  end
endmodule
