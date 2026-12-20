// Design Module

module jk_latch(
  input en, rst,
  input j, k,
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
        case({j, k})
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
            q= ~q;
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
module tb_jk_latch;
  reg en, rst;
  reg j, k;
  wire q, q_n;
  integer i;
  jk_latch dut(
    .en(en), .rst(rst),
    .j(j), .k(k),
    .q(q),
    .q_n(q_n)
  );
  initial begin
    rst= 1'b1; #10;
    rst= 1'b0;
    for(i= 0; i< 2** 3; i= i+ 1) begin
      {en, j, k}= i[2:0]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_jk_latch);
    $display("|TIME|EN|RST|J|K|Q|Qn|");
    $display("|-|-|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|%b|%b|", $time, en, rst, j, k, q, q_n);
  end
endmodule
