module mux_2to1 #(
  parameter Width= 1
)(
  input sel,
  input [Width-1:0] in0, in1,
  output [Width-1:0] out
);
  assign out= (sel!= 1'b0)? in1: in0;
endmodule
