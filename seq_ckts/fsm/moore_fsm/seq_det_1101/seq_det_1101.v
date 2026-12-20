// Design Module

module seq_det_1101(
  input clk, rst,
  input in,
  output out_non_overlap, out_overlap
);
  seq_det_non_overlap u0(
    .clk(clk), .rst(rst),
    .in(in),
    .out(out_non_overlap)
  );
  seq_det_overlap u1(
    .clk(clk), .rst(rst),
    .in(in),
    .out(out_overlap)
  );
endmodule

module seq_det_non_overlap(
  input clk, rst,
  input in,
  output reg out
);
  localparam [2:0] S0= 3'd0, S1= 3'd1, S2= 3'd2, S3= 3'd3, S4= 3'd4;
  reg [2:0] state, next_state;
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      state<= S0;
    end
    else begin
      state<= next_state;
    end
  end
  always @(*) begin
    case(state)
      S0: begin
        next_state= (in!= 1'b0)? S1: S0;
      end
      S1: begin
        next_state= (in!= 1'b0)? S2: S0;
      end
      S2: begin
        next_state= (in!= 1'b0)? S2: S3;
      end
      S3: begin
        next_state= (in!= 1'b0)? S4: S0;
      end
      S4: begin
        next_state= (in!= 1'b0)? S1: S0;
      end
      default: begin
        next_state= S0;
      end
    endcase
  end
  always @(*)begin
    case(state)
      S4: begin
        out= 1'b1;
      end
      default: begin
        out= 1'b0;
      end
    endcase
  end
endmodule

module seq_det_overlap(
  input clk, rst,
  input in,
  output reg out
);
  localparam [2:0] S0= 3'd0, S1= 3'd1, S2= 3'd2, S3= 3'd3, S4= 3'd4;
  reg [2:0] state, next_state;
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      state<= S0;
    end
    else begin
      state<= next_state;
    end
  end
  always @(*) begin
    case(state)
      S0: begin
        next_state= (in!= 1'b0)? S1: S0;
      end
      S1: begin
        next_state= (in!= 1'b0)? S2: S0;
      end
      S2: begin
        next_state= (in!= 1'b0)? S2: S3;
      end
      S3: begin
        next_state= (in!= 1'b0)? S4: S0;
      end
      S4: begin
        next_state= (in!= 1'b0)? S2: S0;
      end
      default: begin
        next_state= S0;
      end
    endcase
  end
  always @(*)begin
    case(state)
      S4: begin
        out= 1'b1;
      end
      default: begin
        out= 1'b0;
      end
    endcase
  end
endmodule

// Testbench Module

`timescale 1ns/1ns
module tb_seq_det_1101;
  reg clk, rst;
  reg [7:0] in_seq;
  reg in;
  wire out_non_overlap, out_overlap;
  integer i;
  seq_det_1101 dut(
    .clk(clk), .rst(rst),
    .in(in),
    .out_non_overlap(out_non_overlap), .out_overlap(out_overlap)
  );
  always #5 clk= ~clk;
  initial begin
    in_seq= 8'b11011011;
    clk= 1'b0; rst= 1'b1;
    #10; rst= 1'b0;
    for(i= 0; i< 8; i= i+ 1) begin
      in= in_seq[i]; #10;
    end
    $finish;
  end
  initial begin
    $dumpfile(".vcd");
    $dumpvars(0, tb_seq_det_1101);
    $display("TIME|CLK|RST|IN|OUT_NON_OVERLAP|OUT_OVERLAP|");
    $display("|-|-|-|-|-|-|");
    $monitor("|%0t|%b|%b|%b|%b|%b|", $time, clk, rst, in, out_non_overlap, out_overlap);
  end
endmodule
