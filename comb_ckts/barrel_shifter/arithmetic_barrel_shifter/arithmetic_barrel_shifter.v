module arithmetic_barrel_shifter #(
  parameter Width= 2, Shift= 1
)(
  input signed [Width-1:0] in,
  output signed [Width-1:0] out_signed_left_shift, out_signed_right_shift,
  output signed [Width-1:0] out_signed_left_rotate, out_signed_right_rotate
);
  signed_left_shift #(
    .Width(Width), .Shift(Shift)
  ) u_signed_left_shift(
    .in(in),
    .out(out_signed_left_shift)
  );
  signed_right_shift #(
    .Width(Width), .Shift(Shift)
  ) u_signed_right_shift(
    .in(in),
    .out(out_signed_right_shift)
  );
  signed_left_rotate #(
    .Width(Width), .Shift(Shift)
  ) u_signed_left_rotate(
    .in(in),
    .out(out_signed_left_rotate)
  );
  signed_right_rotate #(
    .Width(Width), .Shift(Shift)
  ) u_signed_right_rotate(
    .in(in),
    .out(out_signed_right_rotate)
  );
endmodule

module signed_left_shift #(
  parameter Width= 2, Shift= 1
)(
  input signed [Width-1:0] in,
  output signed [Width-1:0] out
);
  assign out= in<<< Shift;
endmodule

module signed_right_shift #(
  parameter Width= 2, Shift= 1
)(
  input signed [Width-1:0] in,
  output signed [Width-1:0] out
);
  assign out= in>>> Shift;
endmodule

module signed_left_rotate #(
  parameter Width= 2, Shift= 1
)(
  input signed [Width-1:0] in,
  output signed [Width-1:0] out
);
  assign out= ($unsigned(in)<< Shift)| ($unsigned(in)>> (Width- Shift));
endmodule

module signed_right_rotate #(
  parameter Width= 2, Shift= 1
)(
  input signed [Width-1:0] in,
  output signed [Width-1:0] out
);
  assign out= ($unsigned(in)>> Shift)| ($unsigned(in)<< (Width- Shift));
endmodule
