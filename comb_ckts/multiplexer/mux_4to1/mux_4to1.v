module mux_4to1 #(
  parameter Width= 1
)(
  input [1:0] sel,
  input [Width-1:0] in0, in1, in2, in3,
  output reg [Width-1:0] out
);
  always @(*) begin
    case(sel)
      2'b00: begin
        out= in0;
      end
      2'b01: begin
        out= in1;
      end
      2'b10: begin
        out= in2;
      end
      2'b11: begin
        out= in3;
      end
      default: begin
        out= {Width{1'b0}};
      end
    endcase
  end
endmodule
