module t_ff(
  input clk, rst,
  input t,
  output reg q,
  output q_n
);
  assign q_n= ~q;
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= 1'b0;
    end
    else begin
      q<= (t!= 1'b0)? ~q: q;
    end
  end
endmodule
