module demux_1to4 #(
  parameter Width= 1
)(
  input [1:0] sel,
  input [Width-1:0] in,
  output reg [Width-1:0] out0, out1, out2, out3
);
  always @(*) begin
    {out0, out1, out2, out3}= {Width* 4{1'b0}};
    case(sel)
      2'b00: begin
        out0= in;
      end
      2'b01: begin
        out1= in;
      end
      2'b10: begin
        out2= in;
      end
      2'b11: begin
        out3= in;
      end
      default: begin
        {out0, out1, out2, out3}= {Width* 4{1'b0}};
      end
    endcase
  end
endmodule
