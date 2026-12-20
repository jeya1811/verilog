module seq_det_1101(
  input clk, rst,
  input in,
  output out_non_overlap, out_overlap
);
  seq_det_non_overlap u0(
    .clk(clk), .rst(rst),
    .in(in),
    .out(out_non_overlap)
  );
  seq_det_overlap u1(
    .clk(clk), .rst(rst),
    .in(in),
    .out(out_overlap)
  );
endmodule

module seq_det_non_overlap(
  input clk, rst,
  input in,
  output reg out
);
  localparam [2:0] S0= 3'd0, S1= 3'd1, S2= 3'd2, S3= 3'd3, S4= 3'd4;
  reg [2:0] state, next_state;
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      state<= S0;
    end
    else begin
      state<= next_state;
    end
  end
  always @(*) begin
    case(state)
      S0: begin
        next_state= (in!= 1'b0)? S1: S0;
      end
      S1: begin
        next_state= (in!= 1'b0)? S2: S0;
      end
      S2: begin
        next_state= (in!= 1'b0)? S2: S3;
      end
      S3: begin
        next_state= (in!= 1'b0)? S4: S0;
      end
      S4: begin
        next_state= (in!= 1'b0)? S1: S0;
      end
      default: begin
        next_state= S0;
      end
    endcase
  end
  always @(*)begin
    case(state)
      S4: begin
        out= 1'b1;
      end
      default: begin
        out= 1'b0;
      end
    endcase
  end
endmodule

module seq_det_overlap(
  input clk, rst,
  input in,
  output reg out
);
  localparam [2:0] S0= 3'd0, S1= 3'd1, S2= 3'd2, S3= 3'd3, S4= 3'd4;
  reg [2:0] state, next_state;
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      state<= S0;
    end
    else begin
      state<= next_state;
    end
  end
  always @(*) begin
    case(state)
      S0: begin
        next_state= (in!= 1'b0)? S1: S0;
      end
      S1: begin
        next_state= (in!= 1'b0)? S2: S0;
      end
      S2: begin
        next_state= (in!= 1'b0)? S2: S3;
      end
      S3: begin
        next_state= (in!= 1'b0)? S4: S0;
      end
      S4: begin
        next_state= (in!= 1'b0)? S2: S0;
      end
      default: begin
        next_state= S0;
      end
    endcase
  end
  always @(*)begin
    case(state)
      S4: begin
        out= 1'b1;
      end
      default: begin
        out= 1'b0;
      end
    endcase
  end
endmodule
