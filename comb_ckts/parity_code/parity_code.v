module parity_code #(
  parameter Width= 2,
  parameter Parity= 0
)(
  input [Width-1:0] in_data,
  output [Width:0] out_code,
  output [Width-1:0] out_data,
  output out_error
);
  parity_encoder #(
    .Width(Width),
    .Parity(Parity)
  ) u_parity_encoder(
    .in_data(in_data),
    .out_code(out_code)
  );
  parity_decoder #(
    .Width(Width),
    .Parity(Parity)
  ) u_parity_decoder(
    .in_code(out_code),
    .out_data(out_data),
    .out_error(out_error)
  );
endmodule

module parity_encoder #(
  parameter Width= 2,
  parameter Parity= 0
)(
  input [Width-1:0] in_data,
  output [Width:0] out_code
);
  wire parity;
  assign parity=Parity^ (^in_data);
  assign out_code= {parity, in_data};
endmodule

module parity_decoder #(
  parameter Width= 2,
  parameter Parity= 0
)(
  input [Width:0] in_code,
  output [Width-1:0] out_data,
  output out_error
);
  assign out_error= Parity^ (^in_code);
  assign out_data= (out_error== 1'b0)? in_code[Width-1:0]: {Width{1'bx}};
endmodule
