module pipo_reg #(
  parameter Width= 2
)(
  input clk, rst,
  input [Width-1:0] in,
  output [Width-1:0] out
);
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: pipo
      d_ff u(
        .clk(clk), .rst(rst),
        .d(in[i]),
        .q(out[i])
      );
    end
  endgenerate
endmodule

module d_ff(
  input clk, rst,
  input d,
  output reg q
);
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= 1'b0;
    end
    else begin
      q<= d;
    end
  end
endmodule
