module pulse_sync_with_handshake #(
  parameter Sync_Stage= 2
)(
  input clk_a, clk_b,
  input rst,
  input in,
  output out
);
  reg q, q_del;
  reg [Sync_Stage-1:0] q_sync, ack_sync;
  assign out= q_sync[Sync_Stage-1]& ~q_del;
  always @(posedge clk_a or posedge rst) begin
    if(rst!= 1'b0) begin
      ack_sync<= {Sync_Stage{1'b0}};
      q<= 1'b0;
    end
    else begin
      ack_sync<= {ack_sync[Sync_Stage-2:0], q_sync[Sync_Stage-1]};
      q<= (q| in)& ~ack_sync[Sync_Stage-1];
    end
  end
  always @(posedge clk_b or posedge rst) begin
    if(rst!= 1'b0) begin
      q_sync<= {Sync_Stage{1'b0}};
      q_del<= 1'b0;
    end
    else begin
      q_sync<= {q_sync[Sync_Stage-2:0], q};
      q_del<= q_sync[Sync_Stage-1];
    end
  end
endmodule

module pulse_sync_without_handshake #(
  parameter Stretch_Width= 3,
  parameter Sync_Stage= 2
)(
  input clk_a, clk_b,
  input rst,
  input in,
  output out
);
  reg q, q_del;
  reg [Stretch_Width-1:0] in_stretch;
  reg [Sync_Stage-1:0] q_sync;
  assign out= q_sync[Sync_Stage-1]& ~q_del;
  always @(posedge clk_a or posedge rst) begin
    if(rst!= 1'b0) begin
      in_stretch<= {Stretch_Width{1'b0}};
      q<= 1'b0;
    end
    else begin
      in_stretch<= {in_stretch[Stretch_Width-2:0], in};
      q<= in| (|in_stretch);
    end
  end
  always @(posedge clk_b or posedge rst) begin
    if(rst!= 1'b0) begin
      q_sync<= {Sync_Stage{1'b0}};
      q_del<= 1'b0;
    end
    else begin
      q_sync<= {q_sync[Sync_Stage-2:0], q};
      q_del<= q_sync[Sync_Stage-1];
    end
  end
endmodule
