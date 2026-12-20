module population_counter #(
  parameter Width= 1
)(
  input [Width-1:0] in,
  output reg [$clog2(Width):0] out
);
  integer i;
  always @(*) begin
    out= {$clog2(Width)+ 1{1'b0}};
    for(i= 0; i< Width; i= i+ 1) begin
      if(in[i]!= 1'b0) begin
        out= out+ 1;
      end
    end
  end
endmodule
