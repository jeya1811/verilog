module decade_counter(
  input clk, rst,
  output [3:0] out
);
  wire mod_rst= (out== 4'b1010)|| rst;
  genvar i;
  generate
    for(i= 0; i< 4; i= i+ 1) begin: decade
      if(i== 0) begin
        t_ff u(
          .clk(clk), .rst(mod_rst),
          .t(1'b1),
          .q(out[i])
        );
      end
      else begin
        t_ff u(
          .clk(clk), .rst(mod_rst),
          .t(&(out[i-1:0])),
          .q(out[i])
        );
      end
    end
  endgenerate
endmodule

module t_ff(
  input clk, rst,
  input t,
  output reg q
);
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= 1'b0;
    end
    else begin
      q<= (t!= 1'b0)? ~q: q;
    end
  end
endmodule
