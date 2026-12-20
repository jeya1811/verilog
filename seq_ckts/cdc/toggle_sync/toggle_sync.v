module toggle_sync #(
  parameter Sync_Stage= 2
)(
  input clk_a, clk_b,
  input rst,
  input in,
  output out
);
  reg q, q_del;
  reg [Sync_Stage-1:0] q_sync;
  assign out= q_sync[Sync_Stage-1]^ q_del;
  always @(posedge clk_a or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= 1'b0;
    end
    else begin
      q<= q^ in;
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
