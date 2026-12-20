module tristate_gate #(
  parameter Width= 1
)(
  input en,
  input [Width-1:0] in,
  output [Width-1:0] out_buf_if_0, out_buf_if_1,
  output [Width-1:0] out_not_if_0, out_not_if_1
);
  buf_if_0 #(
    .Width(Width)
  ) u_buf_if_0(
    .en(en),
    .in(in),
    .out(out_buf_if_0)
  );
  buf_if_1 #(
    .Width(Width)
  ) u_buf_if_1(
    .en(en),
    .in(in),
    .out(out_buf_if_1)
  );
  not_if_0 #(
    .Width(Width)
  ) u_not_if_0(
    .en(en),
    .in(in),
    .out(out_not_if_0)
  );
  not_if_1 #(
    .Width(Width)
  ) u_not_if_1(
    .en(en),
    .in(in),
    .out(out_not_if_1)
  );
endmodule

module buf_if_0 #(
  parameter Width= 1
)(
  input en,
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= (en!= 1'b0)? {Width{1'bz}}: in;
endmodule

module buf_if_1 #(
  parameter Width= 1
)(
  input en,
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= (en!= 1'b0)? in: {Width{1'bz}};
endmodule

module not_if_0 #(
  parameter Width= 1
)(
  input en,
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= (en!= 1'b0)? {Width{1'bz}}: ~in;
endmodule

module not_if_1 #(
  parameter Width= 1
)(
  input en,
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= (en!= 1'b0)? ~in: {Width{1'bz}};
endmodule
