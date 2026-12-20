module demux_1to2 #(
  parameter Width= 1
)(
  input sel,
  input [Width-1:0] in,
  output [Width-1:0] out0, out1
);
  assign out0= (sel!= 1'b0)? {Width{1'b0}}: in;
  assign out1= (sel!= 1'b0)? in: {Width{1'b0}};
endmodule
