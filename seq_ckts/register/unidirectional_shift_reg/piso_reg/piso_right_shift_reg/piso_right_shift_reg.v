module piso_right_shift_reg #(
  parameter Width= 2
)(
  input clk, rst,
  input load,
  input [Width-1:0] in,
  output out
);
  wire [Width-1:0] tout;
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: piso_right
      if(i== Width-1) begin
        d_ff u(
          .clk(clk), .rst(rst),
          .d((load!= 1'b0)? in[i]: 1'b0),
          .q(tout[i])
        );
      end
      else begin
        d_ff u(
          .clk(clk), .rst(rst),
          .d((load!= 1'b0)? in[i]: tout[i+1]),
          .q(tout[i])
        );
      end
    end
  endgenerate
  assign out= tout[0];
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
