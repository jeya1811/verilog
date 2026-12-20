module sync_up_down_counter #(
  parameter Width= 2
)(
  input clk, rst,
  input dir, 
  output [Width-1:0] out
);
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: up_down
      if(i== 0) begin
        t_ff u(
          .clk(clk), .rst(rst),
          .t(1'b1),
          .q(out[i])
        );
      end
      else begin
        t_ff u(
          .clk(clk), .rst(rst),
          .t((dir!= 1'b0)? &(~out[i-1:0]): &(out[i-1:0])),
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
