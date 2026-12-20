module alu_4 #(
  parameter Width= 1
)(
  input [1:0] opcode,
  input [Width-1:0] in0, in1,
  output [Width-1:0] out,
  output zero
);
mux_4to1 #(
  .Width(Width)
) u_mux_4to1(
  .sel(opcode),
  .in0(in0), .in1(in1),
  .out(out)
);
  assign zero= (out== {Width{1'b0}});
endmodule

module mux_4to1 #(
  parameter Width= 1
)(
  input [1:0] sel,
  input [Width-1:0] in0, in1,
  output reg [Width-1:0] out
);
  wire [Width-1:0] out_and, out_or, out_not, out_xor;
  and_gate #(
    .Width(Width)
  ) u_and_gate(
    .in0(in0), .in1(in1),
    .out(out_and)
  );
  or_gate #(
    .Width(Width)
  ) u_or_gate(
    .in0(in0), .in1(in1),
    .out(out_or)
  );
  not_gate #(
    .Width(Width)
  ) u_not_gate(
    .ip(in0),
    .out(out_not)
  );
  xor_gate #(
    .Width(Width)
  ) u_xor_gate(
    .in0(in0), .in1(in1),
    .out(out_xor)
  );
  always @(*) begin
    case(sel)
      2'b00: begin
        out= out_and;
      end
      2'b01: begin
        out= out_or;
      end
      2'b10: begin
        out= out_not;
      end
      2'b11: begin
        out= out_xor;
      end
      default: begin
        out= {Width{1'b0}};
      end
    endcase
  end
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

module not_gate #(
  parameter Width= 1
)(
  input [Width-1:0] ip,
  output [Width-1:0] out
);
  assign out= ~ip;
endmodule

module xor_gate #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  output [Width-1:0] out
);
  assign out= in0^ in1;
endmodule
