module decoder #(
  parameter Width= 2
)(
  input en,
  input [Width-1:0] in,
  output [(2**Width)-1:0] out
);
  assign out= en? {{(2** Width)- 1{1'b0}}, 1'b1}<< in: {{(2** Width){1'b0}}};
endmodule
