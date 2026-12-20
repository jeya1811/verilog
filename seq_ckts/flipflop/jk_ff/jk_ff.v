module jk_ff(
  input clk, rst,
  input j, k,
  output reg q,
  output q_n
);
  assign q_n= ~q;
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= 1'b0;
    end
    else begin
      case({j, k})
        2'b00: begin
          q<= q;
        end
        2'b01: begin
          q<= 1'b0;
        end
        2'b10: begin
          q<= 1'b1;
        end
        2'b11: begin
          q<= ~q;
        end
        default: begin
          q<= 1'bx;
        end
      endcase
    end
  end
endmodule
