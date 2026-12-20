module sipo_bidirectional_shift_reg #(
  parameter Width= 2
)(
  input clk, rst,
  input dir,
  input in,
  output [Width-1:0] out
);
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: sipo_bidirectional
      if(Width== 1) begin
        d_ff u(
          .clk(clk), .rst(rst),
          .d(in),
          .q(out[i])
        );
      end
      else begin
        if(i== 0) begin
          d_ff u(
            .clk(clk) , .rst(rst),
            .d((dir!= 1'b0)? out[i+1]: in),
            .q(out[i])
          );
        end
        else if(i== Width-1) begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((dir!= 1'b0)? in: out[i-1]),
            .q(out[i])
          );
        end
        else begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((dir!= 1'b0)? out[i+1]: out[i-1]),
            .q(out[i])
          );
        end
      end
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
