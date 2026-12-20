module gates #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  output [Width-1:0] out_and, out_or, out_buf, out_not,
  output [Width-1:0] out_nand, out_nor, out_xor, out_xnor
);
  and_gate #(
    .Width(Width)
  ) u_and(
    .in0(in0), .in1(in1),
    .out(out_and)
  );
  or_gate #(
    .Width(Width)
  ) u_or(
    .in0(in0), .in1(in1),
    .out(out_or)
  );
  buf_gate #(
    .Width(Width)
  ) u_buf(
    .in(in0),
    .out(out_buf)
  );
  not_gate #(
    .Width(Width)
  ) u_not(
    .in(in0),
    .out(out_not)
  );
  nand_gate #(
    .Width(Width)
  ) u_nand(
    .in0(in0), .in1(in1),
    .out(out_nand)
  );
  nor_gate #(
    .Width(Width)
  ) u_nor(
    .in0(in0), .in1(in1),
    .out(out_nor)
  );
  xor_gate #(
    .Width(Width)
  ) u_xor(
    .in0(in0), .in1(in1),
    .out(out_xor)
  );
  xnor_gate #(
    .Width(Width)
  ) u_xnor(
    .in0(in0), .in1(in1),
    .out(out_xnor)
  );
endmodule

module and_gate #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  output [Width-1:0] out
);
  assign out= in0& in1;
endmodule

module or_gate #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  output [Width-1:0] out
);
  assign out= in0| in1;
endmodule

module buf_gate #(
  parameter Width= 1
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= in;
endmodule

module not_gate #(
  parameter Width= 1
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  assign out= ~in;
endmodule

module nand_gate #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  output [Width-1:0] out
);
  assign out= ~(in0& in1);
endmodule

module nor_gate #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  output [Width-1:0] out
);
  assign out= ~(in0| in1);
endmodule

module xor_gate #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  output [Width-1:0] out
);
  assign out= in0^ in1;
endmodule

module xnor_gate #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  output [Width-1:0] out
);
  assign out= ~(in0^ in1);
endmodule
