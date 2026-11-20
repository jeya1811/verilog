// Design Module

module sr_latch(
  input en, rst,
  input s, r,
  output reg q,
  output q_n
);
  assign q_n= ~q;
  always @(*) begin
    if(rst)
      q<= 1'b0;
    else if(en) begin
      case({s, r})
        2'b00: q<= q;
        2'b01: q<= 1'b0;
        2'b10: q<= 1'b1;
        2'b11: q<= 1'bx;
      endcase
    end
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_sr_latch;
  reg en, rst;
  reg s, r;
  wire q, q_n;
  integer i;
  sr_latch dut(
    .en(en), .rst(rst),
    .s(s), .r(r),
    .q(q),
    .q_n(q_n)
  );
  initial begin
    rst= 1'b1; #10;
    rst= 1'b0;
    for(i= 0; i< 2** 3; i= i+ 1) begin
      {en, s, r}= i; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_sr_latch);
    $display("|TIME|EN|RST|S|R|Q|Qn|");
    $display("|-|-|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|%b|%b|", $time, en, rst, s, r, q, q_n);
  end
endmodule
