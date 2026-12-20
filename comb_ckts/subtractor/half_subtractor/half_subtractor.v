module half_subtractor(
  input in0, in1,
  output diff, bout
);
  assign diff= in0^ in1;
  assign bout= ~in0& in1;
endmodule
