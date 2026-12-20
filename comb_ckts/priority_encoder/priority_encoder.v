module priority_encoder #(
  parameter Width= 2
)(
  input [Width-1:0] in,
  output reg [$clog2(Width)-1:0] out,
  output valid
);
  integer idx;
  assign valid= |in;
  always @(*) begin
    out= {$clog2(Width){1'b0}};
    for(idx= 0; idx< Width; idx= idx+ 1) begin
      if(in[idx]!= 1'b0) begin
        out= idx[$clog2(Width)-1:0];
      end
    end
  end
endmodule
