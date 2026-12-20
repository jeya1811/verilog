module universal_shift_reg #(
  parameter Width= 2
)(
  input clk, rst,
  input load, dir,
  input serial_in,
  input [Width-1:0] parallel_in,
  output serial_out,
  output [Width-1:0] parallel_out
);
  wire [Width-1:0] tout;
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: universal
      if(Width== 1) begin
        d_ff u(
          .clk(clk), .rst(rst),
          .d((load!= 1'b0)? parallel_in[i]: serial_in),
          .q(tout[i])
        );
      end
      else begin
        if(i== 0) begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((load!= 1'b0)? parallel_in[i]: (dir!= 1'b0)? tout[i+1]: serial_in),
            .q(tout[i])
          );
        end
        else if(i== Width-1) begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((load!= 1'b0)? parallel_in[i]: (dir!= 1'b0)? serial_in: tout[i-1]),
            .q(tout[i])
          );
        end
        else begin
          d_ff u(
            .clk(clk), .rst(rst),
            .d((load!= 1'b0)? parallel_in[i]: (dir!= 1'b0)? tout[i+1]: tout[i-1]),
            .q(tout[i])
          );
        end
      end
    end
  endgenerate
  assign serial_out= (dir!= 1'b0)? tout[0]: tout[Width-1];
  assign parallel_out= tout;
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
