module t_latch(
  input en, rst,
  input t,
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
        case(t)
          1'b0: begin
            q= q;
          end
          1'b1: begin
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
