module icg(
  input clk_in,
  input rst,
  input en,
  output clk_out
);
  reg en_reg;
  assign clk_out= clk_in&& en_reg;
  always @(*) begin
    if(rst!= 1'b0) begin
      en_reg= 1'b0;
    end
    else begin
      if(clk_in== 1'b0) begin
        en_reg= en;
      end
    end
  end
endmodule
