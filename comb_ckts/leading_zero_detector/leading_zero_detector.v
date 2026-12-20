module leading_zero_detector #(
  parameter Width= 1
)(
  input [Width-1:0] in,
  output reg [$clog2(Width):0] out
);
  integer i;
  always @(*) begin
    out= {$clog2(Width)+ 1{1'b0}};
    for(i= Width-1; i>= 0; i= i- 1) begin
      if((in[i]== 1'b0)&& (out== Width- i- 1)) begin
        out= out+ 1;
      end
    end
  end
endmodule
