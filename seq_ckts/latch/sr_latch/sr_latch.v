// Design Module

module sr_latch(
  input en, rst,
  input s, r,
  output reg q,
  output q_n
);
  assign q_n= ~q;
  always @(*) begin
    if(rst!= 1'b0) begin
      q= 1'b0;
    end
    else begin
      if(en!= 1'b0) begin
        case({s, r})
          2'b00: begin
            q= q;
          end
          2'b01: begin
            q= 1'b0;
          end
          2'b10: begin
            q= 1'b1;
          end
          2'b11: begin
            q= 1'bx;
          end
          default: begin
            q= 1'bx;
          end
        endcase
      end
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
      {en, s, r}= i[2:0]; #10;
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
