module d_latch(
  input en, rst,
  input d,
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
        q= d;
      end
    end
  end
endmodule
