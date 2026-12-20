module decrementer #(
  parameter Width= 1
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= in- 1'b1;
endmodule
