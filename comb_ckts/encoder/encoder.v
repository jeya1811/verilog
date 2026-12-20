module encoder#(
  parameter Width= 2
)(
  input [Width-1:0] in,
  output reg [$clog2(Width)-1:0] out,
  output valid
);
  integer idx;
  assign valid= (in!= {Width{1'b0}})&& ((in& (in- {{Width- 1{1'b0}}, 1'b1}))== {Width{1'b0}});
  always @(*) begin
    out= {$clog2(Width){1'b0}};
    for(idx= 0; idx< Width; idx= idx+ 1) begin
      if(in[idx]!= 1'b0) begin
        out= out| idx[$clog2(Width)-1:0];
      end
    end
  end
endmodule
