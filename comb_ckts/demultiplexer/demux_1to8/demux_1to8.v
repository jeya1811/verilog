module demux_1to8 #(
  parameter Width= 1
)(
  input [2:0] sel,
  input [Width-1:0] in,
  output reg [Width-1:0] out0, out1, out2, out3,
  output reg [Width-1:0] out4, out5, out6, out7
);
  always @(*) begin
    {out0, out1, out2, out3}= {Width* 4{1'b0}};
    {out4, out5, out6, out7}= {Width* 4{1'b0}};
    case(sel)
      3'b000: begin
        out0= in;
      end
      3'b001: begin
        out1= in;
      end
      3'b010: begin
        out2= in;
      end
      3'b011: begin
        out3= in;
      end
      3'b100: begin
        out4= in;
      end
      3'b101: begin
        out5= in;
      end
      3'b110: begin
        out6= in;
      end
      3'b111: begin
        out7= in;
      end
      default: begin
        {out0, out1, out2, out3}= {Width* 4{1'b0}};
        {out4, out5, out6, out7}= {Width* 4{1'b0}};
      end
    endcase
  end
endmodule
