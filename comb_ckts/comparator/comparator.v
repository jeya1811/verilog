module comparator #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  output out_gt, out_eq, out_lt
);
  assign out_gt= in0> in1;
  assign out_eq= in0== in1;
  assign out_lt= in0< in1;
endmodule
