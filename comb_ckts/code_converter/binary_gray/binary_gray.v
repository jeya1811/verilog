module binary_gray #(
  parameter Width= 2
)(
  input [Width-1:0] in,
  output [Width-1:0] out_gray,
  output [Width-1:0] out_binary
);
  binary_to_gray #(.Width(Width)) u0(.in(in), .out(out_gray));
  gray_to_bin #(.Width(Width)) u1(.in(out_gray), .out(out_binary));
endmodule

module binary_to_gray #(
  parameter Width= 2
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: bin_2_gray
      if(i== Width-1) begin
        assign out[i]= in[i];
      end
      else begin
        assign out[i]= in[i]^ in[i+1];
      end
    end
  endgenerate
endmodule

module gray_to_bin #(
  parameter Width= 2
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: gray_2_bin
      if(i== Width-1) begin
        assign out[i]= in[i];
      end
      else begin
        assign out[i]= in[i]^ out[i+1];
      end
    end
  endgenerate
endmodule
