module alu_2 #(
  parameter Width= 1
)(
  input opcode,
  input [Width-1:0] in0, in1,
  output [Width-1:0] out,
  output zero, carry, sign, overflow
);
  wire sign_diff= in0[Width-1]^ in1[Width-1];
  wire sign_change= out[Width-1]^ in0[Width-1]; 
  mux_2to1 #(
    .Width(Width)
  ) u_mux_2to1(
    .sel(opcode),
    .in0(in0), .in1(in1),
    .out(out),
    .carry(carry)
  );
  assign zero= (out== {Width{1'b0}});
  assign sign= out[Width-1];
  assign overflow= (opcode== 1'b0)? (~sign_diff& sign_change): (sign_diff& sign_change);
endmodule

module mux_2to1 #(
  parameter Width= 1
)(
  input sel,
  input [Width-1:0] in0, in1,
  output reg [Width-1:0] out,
  output reg carry
);
  wire [Width-1:0] out_add, out_sub;
  wire cout_add, bout_sub;
  add #(
    .Width(Width)
  ) u_add(
    .in0(in0), .in1(in1),
    .out(out_add),
    .cout(cout_add)
  );
  sub #(
    .Width(Width)
  ) u_sub(
    .in0(in0), .in1(in1),
    .out(out_sub),
    .bout(bout_sub)
  );
  always @(*) begin
    carry= 1'bx;
    case(sel)
      1'b0: begin
        out= out_add;
        carry= cout_add;
      end
      1'b1: begin
        out= out_sub;
        carry= bout_sub;
      end
      default: begin
        out= {Width{1'bx}};
        carry= 1'bx;
      end
    endcase
  end
endmodule

module add #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  output [Width-1:0] out,
  output cout
);
  assign {cout, out}= in0+ in1;
endmodule

module sub #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  output [Width-1:0] out,
  output bout
);
  assign out= in0- in1;
  assign bout= in0< in1;
endmodule
