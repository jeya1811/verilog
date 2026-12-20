module ripple_carry_adder #(
  parameter Width= 1
)(
  input [Width-1:0] in0, in1,
  input cin,
  output [Width-1:0] sum,
  output cout
);
  wire [Width:0] carry;
  assign carry[0]= cin;
  assign cout= carry[Width];
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin: fa
      full_adder u(
        .in0(in0[i]), .in1(in1[i]),
        .cin(carry[i]),
        .sum(sum[i]),
        .cout(carry[i+1])
      );
    end
  endgenerate
endmodule

module full_adder(
  input in0, in1, cin,
  output sum, cout
);
  assign sum= in0^ in1^ cin;
  assign cout= (in0& in1)| ((in0^ in1)& cin);
endmodule
