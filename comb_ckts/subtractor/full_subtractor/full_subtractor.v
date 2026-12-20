module full_subtractor(
  input in0, in1, bin,
  output diff, bout
);
  assign diff= in0^ in1^ bin;
  assign bout= (~in0& in1)| ((in0~^ in1)& bin);
endmodule
