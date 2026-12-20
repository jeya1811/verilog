module logical_barrel_shifter #(
  parameter Width= 2, Shift= 1
)(
  input [Width-1:0] in,
  output [Width-1:0] out_logical_left_shift, out_logical_right_shift,
  output [Width-1:0] out_logical_left_rotate, out_logical_right_rotate
);
  logical_left_shift #(
    .Width(Width), .Shift(Shift)
  ) u_logical_left_shift(
    .in(in),
    .out(out_logical_left_shift)
  );
  logical_right_shift #(
    .Width(Width), .Shift(Shift)
  ) u_logical_right_shift(
    .in(in),
    .out(out_logical_right_shift)
  );
  logical_left_rotate #(
    .Width(Width), .Shift(Shift)
  ) u_logical_left_rotate(
    .in(in),
    .out(out_logical_left_rotate)
  );
  logical_right_rotate #(
    .Width(Width), .Shift(Shift)
  ) u_logical_right_rotate(
    .in(in),
    .out(out_logical_right_rotate)
  );
endmodule

module logical_left_shift #(
  parameter Width= 2, Shift= 1
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= in<< Shift;
endmodule

module logical_right_shift #(
  parameter Width= 2, Shift= 1
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= in>> Shift;
endmodule

module logical_left_rotate #(
  parameter Width= 2, Shift= 1
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= (in<< Shift)| (in>> (Width- Shift));
endmodule

module logical_right_rotate #(
  parameter Width= 2, Shift= 1
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= (in>> Shift)| (in<< (Width- Shift));
endmodule
