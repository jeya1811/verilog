module half_adder(
  input in0, in1,
  output sum, cout
);
  assign sum= in0^ in1;
  assign cout= in0& in1;
endmodule
